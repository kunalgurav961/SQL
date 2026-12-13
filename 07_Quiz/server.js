/*
  SQL Quiz server: no packages needed, just Node.js.

    node server.js          then open http://localhost:3000

  Saves two files next to this one:
    users.json      everyone who registered (id, name, username, email)
    responses.json  every submitted quiz (user info, score, each answer)
*/
const http = require("http");
const fs = require("fs");
const path = require("path");

const PORT = process.env.PORT || 3000;
const DIR = __dirname;
const USERS_FILE = path.join(DIR, "users.json");
const RESPONSES_FILE = path.join(DIR, "responses.json");

// only these files are served to the browser (never the .json data files)
const STATIC = {
  "/": ["index.html", "text/html; charset=utf-8"],
  "/index.html": ["index.html", "text/html; charset=utf-8"],
  "/busted.mp3": ["busted.mp3", "audio/mpeg"],
  "/mission-passed.mp3": ["mission-passed.mp3", "audio/mpeg"],
};

/* ---------- JSON file helpers ---------- */

function readJson(file) {
  if (!fs.existsSync(file)) return [];
  const text = fs.readFileSync(file, "utf8").trim();
  return text ? JSON.parse(text) : [];
}

// write to a temp file first, then rename, so a crash never leaves half a file
function writeJson(file, data) {
  const tmp = file + ".tmp";
  fs.writeFileSync(tmp, JSON.stringify(data, null, 2) + "\n");
  fs.renameSync(tmp, file);
}

function nextUserId(users) {
  const max = users.reduce((m, u) => Math.max(m, parseInt(u.id.replace(/\D/g, ""), 10) || 0), 0);
  return "U" + String(max + 1).padStart(4, "0");      // U0001, U0002, ...
}

function publicUser(u) {
  return { id: u.id, name: u.name, username: u.username, email: u.email };
}

/* ---------- API ---------- */

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const USERNAME_RE = /^[a-z0-9_.]{3,20}$/;

const routes = {
  // new user: { name, username, email }  ->  { user }
  "POST /api/register"(body) {
    const name = String(body.name || "").trim();
    const username = String(body.username || "").trim().toLowerCase();
    const email = String(body.email || "").trim().toLowerCase();

    if (name.length < 2 || name.length > 60) return [400, { error: "Enter your full name (2 to 60 characters)." }];
    if (!USERNAME_RE.test(username)) return [400, { error: "Username: 3 to 20 characters, only letters, numbers, _ and ." }];
    if (!EMAIL_RE.test(email) || email.length > 100) return [400, { error: "Enter a valid email address." }];

    const users = readJson(USERS_FILE);
    if (users.some(u => u.username === username)) return [409, { error: "That username is taken. Pick another, or use \"I already registered\"." }];
    if (users.some(u => u.email === email)) return [409, { error: "That email is already registered. Use \"I already registered\" instead." }];

    const user = { id: nextUserId(users), name, username, email, registeredAt: new Date().toISOString() };
    users.push(user);
    writeJson(USERS_FILE, users);
    return [201, { user: publicUser(user) }];
  },

  // returning user: { login } = user ID, username or email  ->  { user, attempts }
  "POST /api/login"(body) {
    const login = String(body.login || "").trim().toLowerCase();
    if (!login) return [400, { error: "Enter your user ID, username or email." }];

    const user = readJson(USERS_FILE).find(u =>
      u.id.toLowerCase() === login || u.username === login || u.email === login);
    if (!user) return [404, { error: "No user found. Check it, or register as a new user." }];

    const attempts = readJson(RESPONSES_FILE).filter(r => r.user.id === user.id).length;
    return [200, { user: publicUser(user), attempts }];
  },

  // finished quiz: { userId, startedAt, answers: [...] }  ->  { attempt summary }
  "POST /api/submit"(body) {
    const user = readJson(USERS_FILE).find(u => u.id === body.userId);
    if (!user) return [404, { error: "Unknown user. Please register again." }];
    if (!Array.isArray(body.answers) || body.answers.length === 0 || body.answers.length > 200) {
      return [400, { error: "No answers were sent." }];
    }

    const answers = body.answers.map(a => ({
      question: Number(a.question),
      topic: String(a.topic || ""),
      type: String(a.type || ""),
      prompt: String(a.prompt || "").slice(0, 500),
      response: a.response == null ? null : String(a.response).slice(0, 2000),
      correct: a.correct === true,
      wrongTries: Number(a.wrongTries) || 0,
      revealedAnswer: a.revealedAnswer === true,
    }));

    const score = answers.filter(a => a.correct).length;
    const total = answers.length;
    const submittedAt = new Date();
    const startedAt = new Date(body.startedAt);
    const responses = readJson(RESPONSES_FILE);

    const record = {
      attemptId: "A" + String(responses.length + 1).padStart(4, "0"),
      user: publicUser(user),
      score,
      total,
      percentage: Math.round((score / total) * 100),
      answered: answers.filter(a => a.response !== null).length,
      startedAt: isNaN(startedAt) ? null : startedAt.toISOString(),
      submittedAt: submittedAt.toISOString(),
      timeTakenSeconds: isNaN(startedAt) ? null : Math.round((submittedAt - startedAt) / 1000),
      answers,
    };
    responses.push(record);
    writeJson(RESPONSES_FILE, responses);

    const { answers: _, ...summary } = record;
    return [201, summary];
  },
};

/* ---------- HTTP server ---------- */

function send(res, status, body, type = "application/json; charset=utf-8") {
  res.writeHead(status, { "Content-Type": type, "Cache-Control": "no-store" });
  res.end(type.startsWith("application/json") ? JSON.stringify(body) : body);
}

function readBody(req) {
  return new Promise((resolve, reject) => {
    let data = "";
    req.on("data", chunk => {
      data += chunk;
      if (data.length > 200_000) { reject(new Error("too large")); req.destroy(); }
    });
    req.on("end", () => {
      try { resolve(data ? JSON.parse(data) : {}); } catch { reject(new Error("bad json")); }
    });
  });
}

http.createServer(async (req, res) => {
  const url = new URL(req.url, "http://localhost").pathname;

  const route = routes[`${req.method} ${url}`];
  if (route) {
    try {
      const [status, body] = route(await readBody(req));
      return send(res, status, body);
    } catch (err) {
      console.error(err);
      return send(res, 400, { error: "Bad request." });
    }
  }

  const file = req.method === "GET" && STATIC[url];
  if (file) return send(res, 200, fs.readFileSync(path.join(DIR, file[0])), file[1]);

  send(res, 404, "Not found", "text/plain");
}).listen(PORT, "127.0.0.1", () => {
  console.log(`SQL Quiz running at http://localhost:${PORT}`);
  console.log(`Users     -> ${USERS_FILE}`);
  console.log(`Responses -> ${RESPONSES_FILE}`);
});

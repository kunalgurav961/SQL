-- Active: 1796737363633@@127.0.0.1@3306@instagram

-- Practice table for SELECT queries
CREATE TABLE posts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    caption VARCHAR(255),
    category VARCHAR(30),
    post_type VARCHAR(10),          -- 'photo', 'reel', 'carousel'
    likes INT,
    comments INT,
    shares INT,
    location VARCHAR(50),           -- some rows are NULL on purpose
    is_sponsored BOOLEAN DEFAULT FALSE,
    posted_at DATETIME
);

INSERT INTO posts (username, caption, category, post_type, likes_count, comments, shares, location, is_sponsored, posted_at) VALUES
('om', 'Morning chai with a view', 'food', 'photo', 1200, 45, 10, 'Mumbai', FALSE, '2026-01-05 08:30:00'),
('priya', 'My skincare routine', 'beauty', 'reel', 15400, 320, 210, 'Delhi', TRUE, '2026-01-07 19:15:00'),
('rahul', 'Leg day never skip', 'fitness', 'reel', 8700, 150, 95, 'Pune', FALSE, '2026-01-10 06:45:00'),
('sneha', 'Sunset at Goa beach', 'travel', 'carousel', 22100, 540, 380, 'Goa', FALSE, '2026-01-12 18:20:00'),
('om', 'Homemade pav bhaji recipe', 'food', 'reel', 9800, 210, 160, 'Mumbai', FALSE, '2026-01-15 13:00:00'),
('arjun', 'New laptop unboxing', 'tech', 'reel', 31500, 890, 450, 'Bangalore', TRUE, '2026-01-18 20:00:00'),
('kavya', 'Coffee art practice', 'food', 'photo', 640, 12, 2, NULL, FALSE, '2026-01-20 09:10:00'),
('priya', 'Festive makeup look', 'beauty', 'carousel', 18900, 410, 230, 'Delhi', TRUE, '2026-01-25 17:45:00'),
('rahul', '5km run done', 'fitness', 'photo', 2300, 60, 8, 'Pune', FALSE, '2026-02-01 07:00:00'),
('sneha', 'Manali snowfall', 'travel', 'reel', 45200, 1200, 980, 'Manali', FALSE, '2026-02-03 11:30:00'),
('vikram', 'Street photography series', 'photography', 'carousel', 5400, 98, 40, 'Kolkata', FALSE, '2026-02-05 16:00:00'),
('arjun', 'Top 5 coding tips', 'tech', 'reel', 27800, 760, 620, 'Bangalore', FALSE, '2026-02-08 21:00:00'),
('kavya', 'Weekend baking', 'food', 'carousel', 3100, 75, 20, 'Chennai', FALSE, '2026-02-10 15:20:00'),
('om', 'Gym progress 3 months', 'fitness', 'photo', 4500, 130, 25, 'Mumbai', FALSE, '2026-02-14 10:00:00'),
('neha', 'Dance cover trending song', 'entertainment', 'reel', 67000, 2100, 1500, 'Hyderabad', FALSE, '2026-02-16 22:00:00'),
('vikram', 'Golden hour portraits', 'photography', 'photo', 7600, 140, 55, 'Kolkata', TRUE, '2026-02-20 17:30:00'),
('priya', 'Budget lipstick review', 'beauty', 'reel', 12300, 280, 140, NULL, TRUE, '2026-02-22 19:00:00'),
('sneha', 'Rishikesh rafting', 'travel', 'reel', 38000, 950, 700, 'Rishikesh', TRUE, '2026-03-01 12:00:00'),
('rahul', 'Protein smoothie recipe', 'fitness', 'reel', 6200, 110, 70, 'Pune', FALSE, '2026-03-04 08:00:00'),
('neha', 'Behind the scenes shoot', 'entertainment', 'carousel', 29000, 650, 300, 'Mumbai', FALSE, '2026-03-07 14:00:00'),
('arjun', 'Smartphone camera test', 'tech', 'carousel', 14200, 390, 180, 'Bangalore', TRUE, '2026-03-10 18:30:00'),
('kavya', 'Filter coffee at home', 'food', 'reel', 2800, 55, 15, 'Chennai', FALSE, '2026-03-12 07:45:00'),
('om', 'Rainy day vibes', 'lifestyle', 'photo', 900, 20, 3, NULL, FALSE, '2026-03-15 16:10:00'),
('vikram', 'Wildlife at Jim Corbett', 'photography', 'carousel', 19800, 470, 260, 'Uttarakhand', FALSE, '2026-03-18 06:30:00'),
('neha', 'Comedy skit with friends', 'entertainment', 'reel', 88000, 3400, 2600, 'Hyderabad', FALSE, '2026-03-21 21:30:00'),
('sneha', 'Packing tips for travel', 'travel', 'carousel', 11500, 300, 420, NULL, FALSE, '2026-03-25 10:00:00'),
('priya', 'Hair care myths', 'beauty', 'reel', 9900, 260, 190, 'Delhi', FALSE, '2026-03-28 18:00:00'),
('arjun', 'My desk setup 2026', 'tech', 'photo', 21000, 600, 150, 'Bangalore', FALSE, '2026-04-02 20:15:00'),
('rahul', 'Yoga for beginners', 'fitness', 'carousel', 7300, 190, 210, NULL, TRUE, '2026-04-05 06:00:00'),
('kavya', 'Idli sambar Sunday', 'food', 'photo', 1500, 30, 5, 'Chennai', FALSE, '2026-04-08 09:30:00');

SELECT * FROM posts;

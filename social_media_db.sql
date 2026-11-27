
DROP TABLE IF EXISTS likes CASCADE;
DROP TABLE IF EXISTS comments CASCADE;
DROP TABLE IF EXISTS posts CASCADE;
DROP TABLE IF EXISTS users CASCADE;


CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    email VARCHAR(100) UNIQUE,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id)
        ON DELETE CASCADE,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(post_id)
        ON DELETE CASCADE,
    user_id INTEGER REFERENCES users(user_id)
        ON DELETE CASCADE,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE likes (
    like_id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(post_id)
        ON DELETE CASCADE,
    user_id INTEGER REFERENCES users(user_id)
        ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO users (username, email, full_name)
VALUES
('martin', 'martin@gmail.com', 'Martin Muchemi'),
('james', 'james@gmail.com', 'James Mwangi'),
('ann', 'ann@gmail.com', 'Ann Wanjiku'),
('brian', 'brian@gmail.com', 'Brian Kamau'),
('alice', 'alice@gmail.com', 'Alice Njeri');


INSERT INTO posts (user_id, content)
VALUES
(1, 'Welcome to our new social media platform!'),
(2, 'Learning PostgreSQL is interesting.'),
(3, 'Today is a beautiful day!'),
(4, 'Technology is changing the world.'),
(5, 'Enjoying my software development journey.'),
(1, 'Working on a new coding project.'),
(2, 'Never stop learning new things.'),
(3, 'Have a wonderful weekend everyone!');


INSERT INTO comments (post_id, user_id, comment_text)
VALUES
(1, 2, 'Welcome Martin!'),
(1, 3, 'Great platform!'),
(2, 1, 'I agree with you.'),
(2, 4, 'PostgreSQL is powerful.'),
(3, 5, 'Absolutely beautiful!'),
(4, 1, 'Technology is amazing.'),
(5, 2, 'Keep going!'),
(6, 3, 'Good luck with your project.'),
(7, 4, 'Learning never ends.'),
(8, 5, 'Enjoy your weekend!');



INSERT INTO likes (post_id, user_id)
VALUES
(1, 2),
(1, 3),
(1, 4),
(2, 1),
(2, 3),
(3, 2),
(3, 4),
(4, 5),
(5, 1),
(6, 2);


SELECT * FROM users;


SELECT * FROM posts;


SELECT * FROM comments;


SELECT *
FROM posts
WHERE user_id = 1;


SELECT *
FROM users
WHERE username ILIKE 'a%';


SELECT *
FROM posts
WHERE created_at > '2026-01-01';


SELECT *
FROM posts
ORDER BY created_at DESC;


SELECT COUNT(*) AS total_users
FROM users;


SELECT COUNT(*) AS total_posts
FROM posts;


SELECT COUNT(*) AS total_comments
FROM comments;


SELECT
    posts.post_id,
    posts.content,
    users.username
FROM posts
INNER JOIN users
ON posts.user_id = users.user_id;


SELECT
    comments.comment_text,
    users.username
FROM comments
INNER JOIN users
ON comments.user_id = users.user_id;


SELECT
    comments.comment_text,
    posts.content
FROM comments
INNER JOIN posts
ON comments.post_id = posts.post_id;


SELECT
    posts.content,
    comments.comment_text
FROM posts
LEFT JOIN comments
ON posts.post_id = comments.post_id;


SELECT
    posts.post_id,
    posts.content,
    COUNT(likes.like_id) AS total_likes
FROM posts
LEFT JOIN likes
ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content
ORDER BY posts.post_id;


SELECT
    users.username,
    posts.content
FROM users
INNER JOIN posts
ON users.user_id = posts.user_id;


UPDATE users
SET full_name = 'Martin Taylor Muchemi'
WHERE user_id = 1;


UPDATE posts
SET content = 'I am learning database development!'
WHERE post_id = 1;


ALTER TABLE users
ADD COLUMN bio TEXT;


ALTER TABLE users
ADD COLUMN profile_picture VARCHAR(255);


ALTER TABLE users
ALTER COLUMN username TYPE VARCHAR(100);


CREATE INDEX idx_posts_user_id
ON posts(user_id);


SELECT
    users.username,
    COUNT(posts.post_id) AS total_posts
FROM users
LEFT JOIN posts
ON users.user_id = posts.user_id
GROUP BY users.user_id, users.username
ORDER BY users.username;


SELECT
    posts.content,
    users.username,
    COUNT(likes.like_id) AS total_likes
FROM posts
INNER JOIN users
ON posts.user_id = users.user_id
LEFT JOIN likes
ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content, users.username
ORDER BY total_likes DESC, posts.post_id
LIMIT 5;


SELECT
    users.*
FROM users
LEFT JOIN posts
ON users.user_id = posts.user_id
WHERE posts.post_id IS NULL;


SELECT
    users.username,
    posts.content,
    comments.comment_text
FROM users
INNER JOIN posts
ON users.user_id = posts.user_id
INNER JOIN comments
ON posts.post_id = comments.post_id;

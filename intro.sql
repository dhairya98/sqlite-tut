-- CREATE TABLE users (
--     id INTEGER PRIMARY KEY,
--     name TEXT NOT NULL,
--     username TEXT NOT NULL UNIQUE,
--     email TEXT NOT NULL UNIQUE,
--     age INTEGER,
--     created_at DATETIME DEFAULT CURRENT_TIMESTAMP
-- );

-- ALTER TABLE users ADD COLUMN bio TEXT;

-- DROP TABLE users

-- INSERT INTO users (name, username, email, age, bio) VALUES
-- ('John Doe', 'johndoe', 'john.doe@gmail.com', 30, 'Product Manager'),
-- ('Jane Smith', 'janesmith', 'jane.smith@gmail.com', 25, 'UX Designer'),
-- ('Alice Johnson', 'alicej', 'alice.johnson@gmail.com', 27, 'Data Scientist');

-- SELECT * FROM users
-- WHERE username='dhairya98';

-- UPDATE users
-- SET age = 31, username = 'dhairya98success'
-- WHERE username='dhairya98';

-- SELECT * FROM users

-- DELETE FROM users WHERE username='johndoe';

-- SELECT * FROM users

-- CREATE TABLE posts (
--     id INTEGER PRIMARY KEY,
--     user_id INTEGER REFERENCES users(id),
--     title TEXT NOT NULL,
--     body TEXT NOT NULL
-- );

-- INSERT INTO posts (user_id, title, body) VALUES
-- (1, 'My First Post', 'This is the body of my first post.'),
-- (2, 'Hello World', 'This is a hello world post.'),
-- (3, 'Data Science Tips', 'Some useful tips for data science.');

-- SELECT * FROM posts;

-- SELECT * FROM posts JOIN users ON posts.user_id = users.id;

SELECT * FROM posts p JOIN users u ON p.user_id = u.id;

CREATE VIEW user_posts AS
SELECT 
    p.id AS post_id,
    p.title,
    p.body,
    u.id AS user_id,
    u.name,
    u.username
FROM posts p
JOIN users u ON p.user_id = u.id;

SELECT * FROM user_posts;
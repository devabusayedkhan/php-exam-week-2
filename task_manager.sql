-- task_manager.sql
-- Database: task_manager
-- This file creates the database, tables, sample data and contains example queries.

DROP DATABASE IF EXISTS task_manager;
CREATE DATABASE task_manager;
USE task_manager;

-- Table: users
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: tasks
CREATE TABLE tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  title VARCHAR(255) NOT NULL,
  description TEXT,
  status VARCHAR(30) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Insert sample users
INSERT INTO users (name, email) VALUES
('Rafi Ahmed', 'rafi@gmail.com'),
('Abu Sayed khan', 'devabusayedkhan@gmail.com'),
('Jamil Hasan', 'jamil@gmail.com');

-- Insert sample tasks for each user
INSERT INTO tasks (user_id, title, description, status) VALUES
(1, 'Set up project repo', 'Initialize GitHub repo and add README', 'completed'),
(1, 'Design DB schema', 'Create ER diagram and write SQL', 'completed'),
(1, 'Create seed data', 'Add sample users and tasks', 'pending'),

(2, 'Write frontend layout', 'Implement responsive layout for dashboard', 'in-progress'),
(2, 'Integrate API', 'Connect frontend with backend endpoints', 'pending'),
(2, 'Write unit tests', 'Add tests for components', 'pending'),

(3, 'Deploy to staging', 'Prepare server and deploy build', 'pending'),
(3, 'Fix login bug', 'Resolve session issue on mobile', 'in-progress'),
(3, 'Optimize queries', 'Improve slow SQL queries', 'pending');

-- -----------------------------
-- Example queries (execute in task_manager database)
-- -----------------------------

-- 1) Select all tasks
SELECT * FROM tasks;

-- 2) Update a task's status (example: mark task id=3 as completed)
UPDATE tasks
SET status = 'completed'
WHERE id = 3;

-- 3) Delete a task (example: remove task id=9)
DELETE FROM tasks
WHERE id = 9;

-- 4) Show tasks with sorting and limit/pagination
-- Get latest 5 tasks:
SELECT * FROM tasks
ORDER BY created_at DESC
LIMIT 5;

-- Pagination example: page 2 with page_size = 3 (OFFSET = (page-1)*page_size)
-- Page 2:
SELECT * FROM tasks
ORDER BY created_at DESC
LIMIT 3 OFFSET 3;

-- 5) Aggregator functions: how many tasks each user has
SELECT u.id AS user_id, u.name, COUNT(t.id) AS task_count
FROM users u
LEFT JOIN tasks t ON u.id = t.user_id
GROUP BY u.id, u.name
ORDER BY task_count DESC;

-- MAX / MIN example: latest task creation time per user
SELECT u.id AS user_id, u.name, MAX(t.created_at) AS latest_task_time
FROM users u
LEFT JOIN tasks t ON u.id = t.user_id
GROUP BY u.id, u.name;

-- 6) Joins between users and tasks
-- Inner Join (only users with tasks)
SELECT u.id AS user_id, u.name, t.id AS task_id, t.title, t.status
FROM users u
INNER JOIN tasks t ON u.id = t.user_id;

-- Left Join (all users, with tasks if exist)
SELECT u.id AS user_id, u.name, t.id AS task_id, t.title, t.status
FROM users u
LEFT JOIN tasks t ON u.id = t.user_id;

-- Right Join (all tasks, with user info if exists) - note: MySQL supports RIGHT JOIN
SELECT u.id AS user_id, u.name, t.id AS task_id, t.title, t.status
FROM users u
RIGHT JOIN tasks t ON u.id = t.user_id;

-- End of file

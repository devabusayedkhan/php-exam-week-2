-- queries.sql
USE task_manager;

-- Select all tasks
SELECT * FROM tasks;

-- Update status example
UPDATE tasks SET status = 'completed' WHERE id = 3;

-- Delete a task example
DELETE FROM tasks WHERE id = 9;

-- Sorting & Limit
SELECT * FROM tasks ORDER BY created_at DESC LIMIT 5;

-- Pagination example (page 2, page_size 3)
SELECT * FROM tasks ORDER BY created_at DESC LIMIT 3 OFFSET 3;

-- Aggregation: tasks per user
SELECT u.id AS user_id, u.name, COUNT(t.id) AS task_count
FROM users u
LEFT JOIN tasks t ON u.id = t.user_id
GROUP BY u.id, u.name;

-- Joins
SELECT u.id AS user_id, u.name, t.id AS task_id, t.title, t.status
FROM users u
INNER JOIN tasks t ON u.id = t.user_id;

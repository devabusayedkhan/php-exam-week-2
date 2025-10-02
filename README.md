# Module 14 Assignment - Task Manager Database

## Overview
This repository contains the SQL definitions and sample data for a **Task Manager** database created for Module 14 assignment.

**Database name:** `task_manager`

## Tables created
1. `users`
   - `id` INT AUTO_INCREMENT PRIMARY KEY
   - `name` VARCHAR(100)
   - `email` VARCHAR(150) UNIQUE
   - `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP

2. `tasks`
   - `id` INT AUTO_INCREMENT PRIMARY KEY
   - `user_id` INT (foreign key -> users.id)
   - `title` VARCHAR(255)
   - `description` TEXT
   - `status` VARCHAR(30) DEFAULT 'pending'
   - `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP

## Relationship
- A **one-to-many (1:N)** relationship is set: one user can have many tasks.
- Implemented with `tasks.user_id` as a foreign key referencing `users.id` with `ON DELETE CASCADE`.

## Sample data
- 3 users were inserted: Rafi Ahmed, Nadia Karim, and Jamil Hasan.
- Multiple tasks were inserted for each user (see `task_manager.sql`).

## SQL queries included (examples)
- `SELECT * FROM tasks;`
- `UPDATE tasks SET status = 'completed' WHERE id = 3;`
- `DELETE FROM tasks WHERE id = 9;`
- Sorting & pagination: `SELECT * FROM tasks ORDER BY created_at DESC LIMIT 5;`
- Aggregation: `SELECT u.id, u.name, COUNT(t.id) AS task_count FROM users u LEFT JOIN tasks t ON u.id = t.user_id GROUP BY u.id, u.name;`
- Joins: INNER JOIN, LEFT JOIN, RIGHT JOIN examples included.

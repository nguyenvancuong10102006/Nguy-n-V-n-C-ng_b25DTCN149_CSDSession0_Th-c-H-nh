SET SQL_SAFE_UPDATES = 0;
CREATE DATABASE IF NOT EXISTS todo_app;
USE todo_app;
DROP TABLE IF EXISTS Task;

CREATE TABLE Task (
    task_id INT PRIMARY KEY,          
    task_name VARCHAR(50) NOT NULL,    
    details TEXT,  
    status INT                        
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO Task (task_id, task_name, details, status)
VALUES 
    (9, 'làm bài tập elaning', 'Làm bài tập session02 - Môn Cơ sở dữ liệu', 1),
    (10, 'Học SQL cơ bản', 'Xem video hướng dẫn về lệnh', 0);
-- Cập nhật
UPDATE Task 
SET status = 1 
WHERE task_id = 10; 

DELETE FROM Task 
WHERE task_id = 9; 
SELECT * FROM Task;
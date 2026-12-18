CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

CREATE TABLE IF NOT EXISTS books (
  book_id INT PRIMARY KEY,
  title VARCHAR(180) NOT NULL,
  author VARCHAR(120) NOT NULL,
  category VARCHAR(80) NOT NULL,
  total_copies INT NOT NULL DEFAULT 1,
  available_copies INT NOT NULL DEFAULT 1,
  status ENUM('Available','Issued') NOT NULL DEFAULT 'Available',
  CHECK (total_copies >= 0), CHECK (available_copies >= 0),
  CHECK (available_copies <= total_copies)
);

CREATE TABLE IF NOT EXISTS students (
  student_id INT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  department VARCHAR(100),
  email VARCHAR(150),
  phone VARCHAR(25)
);

CREATE TABLE IF NOT EXISTS book_issues (
  issue_id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT NOT NULL,
  student_id INT NOT NULL,
  issue_date DATE NOT NULL,
  due_date DATE NOT NULL,
  return_date DATE NULL,
  status ENUM('Issued','Returned') NOT NULL DEFAULT 'Issued',
  fine DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  CONSTRAINT fk_issue_book FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE RESTRICT,
  CONSTRAINT fk_issue_student FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE RESTRICT
);

-- Optional sample data for a quick first run:
INSERT IGNORE INTO books(book_id,title,author,category,total_copies,available_copies,status) VALUES
(101,'Wings of Fire','A. P. J. Abdul Kalam','Biography',3,3,'Available'),
(102,'The Alchemist','Paulo Coelho','Fiction',2,2,'Available'),
(103,'Introduction to Algorithms','Thomas H. Cormen','Computer Science',2,2,'Available');
INSERT IGNORE INTO students(student_id,name,department,email,phone) VALUES
(1001,'Sample Student','Computer Science','student@example.com','9000000000');

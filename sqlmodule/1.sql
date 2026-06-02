create database fsd;
use fsd;
create table Users( user_id int primary key auto_increment,full_name varchar(100) not null,email varchar(100) unique not null,city varchar(100) not null,registration_date date not null);
insert into Users (full_name,email,city,registration_date)
values ('vani prasanna','vani@gmail.com','hyderabad','2025-06-01'),
('Ashu', 'ashu@gmail.com', 'Chennai', '2025-06-02'),
('Rishika', 'rishika@gmail.com', 'Bangalore', '2025-06-03'),
('Sahithi', 'sahithi@gmail.com', 'Mumbai', '2025-06-04'),
('Srindhi', 'srindhi@gmail.com', 'Delhi', '2025-06-05');
CREATE TABLE Events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    city VARCHAR(100) NOT NULL,
    start_date DATETIME NOT NULL,
    end_date DATETIME NOT NULL,
    status ENUM('upcoming','completed','cancelled'),
    organizer_id INT,
    FOREIGN KEY (organizer_id) REFERENCES Users(user_id)
);
INSERT INTO Events
(title, description, city, start_date, end_date, status, organizer_id)
VALUES
('Tech Fest 2025', 'Technology event for students', 'Hyderabad',
'2025-07-10 10:00:00', '2025-07-10 05:00:00', 'upcoming', 1),

('AI Workshop', 'Workshop on Artificial Intelligence', 'Bangalore',
'2025-07-15 09:00:00', '2025-07-15 04:00:00', 'upcoming', 2),

('Web Development Bootcamp', 'Frontend and Backend training', 'Chennai',
'2025-08-01 10:00:00', '2025-08-03 05:00:00', 'upcoming', 3),

('Cyber Security Seminar', 'Awareness about cyber attacks', 'Mumbai',
'2025-06-20 11:00:00', '2025-06-20 03:00:00', 'completed', 4),

('Cloud Computing Conference', 'Discussion on cloud technologies', 'Delhi',
'2025-09-05 09:30:00', '2025-09-05 06:00:00', 'upcoming', 5);
CREATE TABLE Sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    title VARCHAR(200) NOT NULL,
    speaker_name VARCHAR(100) NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
INSERT INTO Sessions
(event_id, title, speaker_name, start_time, end_time)
VALUES
(1, 'Opening Ceremony', 'Vani Prasanna',
'2025-07-10 10:00:00', '2025-07-10 11:00:00'),

(2, 'Introduction to AI', 'Ashu',
'2025-07-15 09:00:00', '2025-07-15 10:30:00'),

(3, 'HTML & CSS Basics', 'Rishika',
'2025-08-01 10:00:00', '2025-08-01 12:00:00'),

(4, 'Cyber Attack Prevention', 'Sahithi',
'2025-06-20 11:00:00', '2025-06-20 01:00:00'),

(5, 'Cloud Services Overview', 'Srindhi',
'2025-09-05 09:30:00', '2025-09-05 11:00:00');
CREATE TABLE Registrations (
    registration_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    event_id INT,
    registration_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
INSERT INTO Registrations
(user_id, event_id, registration_date)
VALUES
(1, 1, '2025-06-20'),
(2, 2, '2025-06-21'),
(3, 3, '2025-06-22'),
(4, 4, '2025-06-23'),
(5, 5, '2025-06-24');
CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    event_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    feedback_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
INSERT INTO Feedback
(user_id, event_id, rating, comments, feedback_date)
VALUES
(1, 1, 5, 'Excellent event', '2025-07-11'),
(2, 2, 4, 'Very informative', '2025-07-16'),
(3, 3, 5, 'Loved the workshop', '2025-08-04'),
(4, 4, 3, 'Good but can improve', '2025-06-21'),
(5, 5, 4, 'Great learning experience', '2025-09-06');
CREATE TABLE Resources (
    resource_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    resource_type ENUM('pdf','image','link'),
    resource_url VARCHAR(255) NOT NULL,
    uploaded_at DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
INSERT INTO Resources
(event_id, resource_type, resource_url, uploaded_at)
VALUES
(1, 'pdf', 'https://portal.com/resources/techfest.pdf',
'2025-07-01 10:00:00'),

(2, 'image', 'https://portal.com/resources/aiworkshop.jpg',
'2025-07-05 11:00:00'),

(3, 'link', 'https://portal.com/resources/webdev_docs',
'2025-07-20 09:30:00'),

(4, 'pdf', 'https://portal.com/resources/cybersecurity.pdf',
'2025-06-15 02:00:00'),

(5, 'image', 'https://portal.com/resources/cloudcomputing.png',
'2025-08-25 04:30:00');
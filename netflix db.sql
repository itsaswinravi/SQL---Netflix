CREATE DATABASE Netflixdb1;
USE Netflixdb1;
CREATE TABLE Users(
user_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
email VARCHAR(150) unique NOT NULL,
registration_date DATE NOT NULL,
plan ENUM('Basic', 'Standard', 'Premium') DEFAULT 'Basic');
CREATE TABLE Movies(
movie_id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR(200) NOT NULL,
genre VARCHAR(100) NOT NULL,
release_year YEAR NOT NULL,
rating DECIMAL(3,1) not null);
CREATE TABLE WatchHistory(
watch_id INT PRIMARY KEY AUTO_INCREMENT,
user_id int,
FOREIGN KEY (user_id) REFERENCES Users(user_id),
movie_id INT,
FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
watched_date DATE NOT NULL,
completion_percentage INT CHECK (completion_percentage>=0 AND completion_percentage<=100) );
CREATE TABLE Reviews(
review_id INT PRIMARY KEY AUTO_INCREMENT,
movie_id INT,
FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
user_id INT,
FOREIGN KEY (user_id) REFERENCES Users(user_id),
review_text TEXT,
rating decimal(2,1) CHECK (rating >=0 AND rating <=5),
review_date DATE NOT NULL
);
INSERT INTO Users (name,email,registration_date,plan)
VALUES
('Karl','karl@123@gmail.com','2026-02-01','Premium'),
('Bob','Bob@gmail.com','2026-08-21','Basic'),
('Leo','leo@gmail.com','2026-12-12','Standard'),
('Jake','jake@123@gmail.com','205-02-25','Premium');
INSERT INTO Movies(title,genre,release_year,rating)
VALUES
('the boys','Sci-Fi','2018',8.8),
('GOT','History','2011',9.1),
('Breaking Bad','Drama','2008',9.5),
('Stranger Things', 'Drama', 2016, 8.7),
('Black Mirror', 'Sci-Fi', 2011, 8.8);
INSERT INTO WatchHistory (user_id, movie_id, watched_date,completion_percentage)
VALUES
(1, 1, '2024-02-05', 100),
(2, 2, '2024-02-06', 80),
(3, 3, '2024-02-10', 50),
(4, 4, '2024-02-15', 100),
(1, 5, '2024-02-18', 90);
INSERT INTO Reviews (movie_id, user_id, review_text, rating, review_date) 
VALUES
(1, 1, 'Amazing storyline and great characters!', 4.5, '2024-02-07'),
(2, 2, 'Intense and thrilling!', 5.0, '2024-02-08'),
(3, 3, 'Good show, but slow at times.', 3.5, '2024-02-12'),
(4, 4, 'Fantastic visuals and acting.', 4.8, '2024-02-16');
Use Netflixdb1;
-- 1. List all users subscribed to the Premium plan:
SELECT name FROM Users WHERE Plan = 'Premium';
-- 2. Retrieve all movies in the Drama genre with a rating higher 
SELECT title,rating,genre  FROM Movies
WHERE genre='Drama' AND rating>=8.2;
-- 3. Find the average rating of all movies released after 2015:
SELECT AVG(rating) AS avg_rating
FROM Movies
WHERE release_year> 2015;
-- 4. List the names of users who have watched the movie Stranger Things along with their completion percentage:
SELECT Users.name,WatchHistory.completion_percentage
FROM Users
JOIN WatchHistory ON Users.user_id= WatchHistory.user_id
JOIN Movies ON WatchHistory.movie_id =Movies.movie_id
WHERE Movies.title='Stranger Things';
-- 5. Find the name of the user(s) who rated a movie the highest among all reviews:
SELECT Users.name FROM Users
JOIN Reviews ON Users.user_id = Reviews.user_id
WHERE Reviews.Rating = (SELECT MAX(rating) FROM Reviews);
-- 6. Calculate the number of movies watched by each user and sort by the highest count:
SELECT Users.name,COUNT(WatchHistory.watch_id) AS movies_watched
FROM Users
JOIN WatchHistory ON Users.user_id = WatchHistory.user_id
GROUP BY Users.user_id
ORDER BY movies_watched DESC;
-- 7.List all movies watched by John Doe, including their genre, rating, and his completion percentage:
SELECT Movies.title, Movies.genre, Movies.rating, WatchHistory.completion_percentage
FROM Movies
JOIN WatchHistory ON Movies.movie_id = WatchHistory.movie_id
JOIN Users ON WatchHistory.user_id = Users.user_id
WHERE Users.name = 'Leo';
-- 8.Update the movie's rating for Stranger Things:
SET SQL_SAFE_UPDATES = 0;
UPDATE Movies
SET Rating = 9.9
WHERE title='Stranger Things';
-- 9.Remove all reviews for movies with a rating below 4.0:
DELETE FROM Reviews
WHERE movie_id IN(Select movie_id FROM Movies WHERE rating <4);
-- 10. Fetch all users who have reviewed a movie but have not watched it completely (completion percentage < 100):
SELECT Users.name, Movies.title, Reviews.review_text 
FROM Users 
JOIN Reviews  ON Users.user_id = Reviews.user_id
JOIN Movies  ON Reviews.movie_id = Movies.movie_id
LEFT JOIN WatchHistory  ON Users.user_id = WatchHistory.user_id AND Movies.movie_id = WatchHistory.movie_id
WHERE (WatchHistory.completion_percentage IS NULL OR WatchHistory.completion_percentage < 100);
-- 11. List all movies watched by John Doe along with their genre and his completion percentage:
SELECT Movies.title, Movies.genre, WatchHistory.completion_percentage 
FROM Movies 
JOIN WatchHistory  ON Movies.movie_id = WatchHistory.movie_id
JOIN Users  ON WatchHistory.user_id = Users.user_id
WHERE Users.name = 'Leo';
-- 12.Retrieve all users who have reviewed the movie Stranger Things, including their review text and rating:
SELECT Users.name, Reviews.review_text, Reviews.rating 
FROM Users 
JOIN Reviews  ON Users.user_id = Reviews.user_id
JOIN Movies  ON Reviews.movie_id = Movies.movie_id
WHERE Movies.title = 'Stranger Things';
-- 13. Fetch the watch history of all users, including their name, email, movie title, genre, watched date, and completion percentage:

SELECT Users.name, Users.email, Movies.title, Movies.genre, WatchHistory.watched_date, WatchHistory.completion_percentage 
FROM Users 
JOIN WatchHistory  ON Users.user_id = WatchHistory.user_id
JOIN Movies  ON WatchHistory.movie_id = Movies.movie_id;

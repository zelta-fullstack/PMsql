

CREATE DATABASE pm6;
USE pm6;

SHOW TABLES;



CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



INSERT INTO users (username, email, password) VALUES
('zelta', 'zelta@gmail.com', 'dummy_hash_001'),
('andi', 'andi@gmail.com', 'dummy_hash_002'),
('budi', 'budi@gmail.com', 'dummy_hash_003'),
('citra', 'citra@gmail.com', 'dummy_hash_004'),
('dina', 'dina@gmail.com', 'dummy_hash_005'),
('eko', 'eko@gmail.com', 'dummy_hash_006'),
('farhan', 'farhan@gmail.com', 'dummy_hash_007'),
('gina', 'gina@gmail.com', 'dummy_hash_008'),
('hendra', 'hendra@gmail.com', 'dummy_hash_009'),
('intan', 'intan@gmail.com', 'dummy_hash_010'),
('joko', 'joko@gmail.com', 'dummy_hash_011'),
('karina', 'karina@gmail.com', 'dummy_hash_012'),
('lina', 'lina@gmail.com', 'dummy_hash_013'),
('maya', 'maya@gmail.com', 'dummy_hash_014'),
('nanda', 'nanda@gmail.com', 'dummy_hash_015');



CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    synopsis TEXT NULL,
    release_date DATE NOT NULL,
    duration SMALLINT UNSIGNED NOT NULL
);

ALTER TABLE movies
MODIFY movie_id INT NOT NULL AUTO_INCREMENT;

DESCRIBE movies;



INSERT INTO movies
(title, synopsis, release_date, duration)
VALUES
('Interstellar', 'A journey through space and time to save humanity.', '2014-11-07', 169),
('Inception', 'A thief enters dreams to steal information.', '2010-07-16', 148),
('The Dark Knight', 'Batman faces the Joker in Gotham City.', '2008-07-18', 152),
('Titanic', 'A romantic story aboard the Titanic.', '1997-12-19', 194),
('Avatar', 'A human explores the world of Pandora.', '2009-12-18', 162),
('The Avengers', 'Heroes unite to protect Earth.', '2012-05-04', 143),
('Joker', 'The origin story of Arthur Fleck.', '2019-10-04', 122),
('Frozen', 'Two sisters discover the power of love.', '2013-11-27', 102),
('Coco', 'A boy explores the world of the dead.', '2017-11-22', 105),
('The Conjuring', 'A family experiences supernatural events.', '2013-07-19', 112),
('Parasite', 'A poor family enters the life of a wealthy family.', '2019-05-30', 132),
('The Matrix', 'A hacker discovers the truth about reality.', '1999-03-31', 136),
('Finding Nemo', 'A clownfish searches for his missing son.', '2003-05-30', 100),
('La La Land', 'Two artists pursue their dreams in Los Angeles.', '2016-12-09', 128),
('Dune', 'A young heir faces destiny on a desert planet.', '2021-10-22', 155);



CREATE TABLE genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    genre_name VARCHAR(50) NOT NULL UNIQUE,
    descrition_genre TEXT NULL
);



INSERT INTO genres (genre_name, descrition_genre) VALUES
('Sci-Fi', 'Stories involving futuristic science and technology.'),
('Drama', 'Stories focusing on emotional conflicts.'),
('Action', 'Stories featuring intense physical activities.'),
('Adventure', 'Stories about exploration and journeys.'),
('Thriller', 'Stories involving suspense and tension.'),
('Romance', 'Stories focusing on love and relationships.'),
('Comedy', 'Stories intended to entertain through humor.'),
('Horror', 'Stories designed to create fear.'),
('Fantasy', 'Stories involving magical or supernatural worlds.'),
('Animation', 'Films created using animation techniques.'),
('Mystery', 'Stories involving secrets and investigations.'),
('Crime', 'Stories involving criminal activities.'),
('Documentary', 'Films presenting factual information.'),
('Family', 'Films suitable for family audiences.'),
('Musical', 'Films featuring songs and musical performances.');



CREATE TABLE reviews (
    viw_id INT PRIMARY KEY AUTO_INCREMENT,
    id INT NOT NULL,
    movie_id INT NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    comment TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



INSERT INTO reviews
(id, movie_id, rating, comment)
VALUES
(1, 1, 9.5, 'One of the best movies I have ever watched.'),
(2, 2, 9.0, 'Amazing story with a complicated plot.'),
(3, 3, 9.2, 'The Joker performance was incredible.'),
(4, 4, 8.5, 'A beautiful but heartbreaking love story.'),
(5, 5, 8.8, 'The visual effects are amazing.'),
(6, 6, 8.0, 'A very entertaining superhero movie.'),
(7, 7, 8.7, 'A dark and emotional character study.'),
(8, 8, 8.2, 'A lovely movie with great music.'),
(9, 9, 9.1, 'A touching story about family.'),
(10, 10, 8.0, 'A genuinely scary horror movie.'),
(11, 11, 9.3, 'A brilliant and unpredictable story.'),
(12, 12, 9.4, 'A legendary science fiction movie.'),
(13, 13, 8.6, 'A heartwarming animated adventure.'),
(14, 14, 8.9, 'Beautiful cinematography and music.'),
(15, 15, 8.8, 'An impressive science fiction experience.');



CREATE TABLE movie_genre (
    movie_id INT NOT NULL,
    genre_id INT NOT NULL
);


-- 10. INSERT DATA MOVIE_GENRE

INSERT INTO movie_genre (movie_id, genre_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 5),
(3, 3),
(3, 5),
(4, 6),
(4, 2),
(5, 1),
(5, 4),
(6, 3),
(6, 4),
(7, 2),
(7, 11),
(8, 9),
(8, 10),
(9, 10),
(9, 14),
(10, 8),
(10, 5);


-- SOAL A: QUERY DASAR

-- Soal A1
SELECT * FROM movies;


-- Soal A2
SELECT movie_id, release_date
FROM movies;


-- Soal A3
SELECT title, release_date
FROM movies
WHERE YEAR(release_date) BETWEEN 2015 AND 2026;


-- Soal A4
SELECT movies.title, reviews.rating, movies.duration
FROM movies
JOIN reviews
ON movies.movie_id = reviews.movie_id
WHERE reviews.rating > 8 OR movies.duration > 150;


-- Soal A5
SELECT movies.title, reviews.rating
FROM movies
JOIN reviews
ON movies.movie_id = reviews.movie_id
ORDER BY reviews.rating DESC
LIMIT 5;


-- SOAL B: AGREGASI

-- Soal B1
SELECT * FROM users;


-- Soal B1
SELECT COUNT(id)
FROM users;


-- Soal B2
SELECT COUNT(movie_id)
FROM movies;

SELECT * FROM genres;


-- Soal B3
SELECT
    genres.genre_name,
    COUNT(movie_genre.movie_id) AS film
FROM genres
JOIN movie_genre
ON genres.genre_id = movie_genre.genre_id
GROUP BY genres.genre_name;


-- Soal B4
SELECT
    genres.genre_name,
    ROUND(AVG(reviews.rating), 2) AS rata_rata_rating
FROM genres
JOIN movie_genre
    ON genres.genre_id = movie_genre.genre_id
JOIN reviews
    ON movie_genre.movie_id = reviews.movie_id
GROUP BY genres.genre_id, genres.genre_name;


-- Soal B5
SELECT * FROM genres;

SELECT
    genres.genre_name,
    COUNT(movie_genre.movie_id) AS film
FROM genres
JOIN movie_genre
ON genres.genre_id = movie_genre.genre_id
GROUP BY genres.genre_name
HAVING COUNT(movie_genre.genre_id) >= 3;


-- SOAL C: JOIN DAN AGREGASI

-- Soal C1
SELECT
    movies.title,
    genres.genre_name
FROM movies
JOIN movie_genre
ON movies.movie_id = movie_genre.movie_id
JOIN genres
ON movie_genre.genre_id = genres.genre_id;


-- Soal C2
SELECT
    users.username,
    reviews.comment
FROM users
LEFT JOIN reviews
ON users.id = reviews.user_id;


-- Soal C3
SELECT
    genres.genre_name,
    movie_genre.movie_id
FROM genres
LEFT JOIN movie_genre
ON genres.genre_id = movie_genre.genre_id;


-- Soal C4
SELECT * FROM users;

SELECT
    reviews.comment,
    users.username
FROM reviews
INNER JOIN users
ON reviews.user_id = users.id;


-- Soal C5
SELECT
    movies.title,
    ROUND(AVG(reviews.rating), 2)
FROM movies
LEFT JOIN reviews
ON movies.movie_id = reviews.movie_id
GROUP BY movies.movie_id, movies.title;


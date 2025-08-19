CREATE TABLE TopRatedMovies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(255),
    rating DECIMAL(3, 1),
    release_year INT
);

INSERT INTO TopRatedMovies (movie_id, title, rating, release_year) VALUES
(1, 'The Shawshank Redemption', 9.2, 1994),
(2, 'The Godfather', 9.2, 1972),
(3, 'The Dark Knight', 9.0, 2008),
(4, 'Pulp Fiction', 8.9, 1994);


CREATE TABLE UpcomingMovies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(255),
    rating DECIMAL(3, 1),
    release_year INT
);

INSERT INTO UpcomingMovies (movie_id, title, rating, release_year) VALUES
(5, 'Dune: Part Three', 8.8, 2026),
(6, 'Avatar 3', 8.5, 2025),
(7, 'Joker: Folie à Deux', 8.9, 2024),
(8, 'Inside Out 2', 8.7, 2024);

SELECT * FROM UpcomingMovies;

SELECT title, rating, 'Top Rated' AS category
FROM TopRatedMovies
WHERE rating > 9.0
UNION
SELECT title, rating, 'Upcoming' AS category
FROM UpcomingMovies
WHERE rating > 8.8

ORDER BY rating DESC
LIMIT 5;
SELECT * FROM TopRatedMovies;
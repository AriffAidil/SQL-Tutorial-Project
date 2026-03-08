---Creating Dataset for Table 1
CREATE TABLE Movies (
Movie_Number INTEGER,
Title VARCHAR (200),
Director VARCHAR (200),
Year_Released INTEGER,
Sales INTEGER,
State_Name VARCHAR (200)


);

INSERT INTO Movies (Movie_Number, Title, Director, Year_Released, Sales, State_Name)
VALUES (1, 'Toy Adventure', 'John Longman', 1995, 5000000, 'Kelantan');

INSERT INTO Movies (Movie_Number, Title, Director, Year_Released, Sales, State_Name)
VALUES (2, 'A Bugs Tale', 'John Longman', 1998, 2000000, 'Kelantan');

INSERT INTO Movies (Movie_Number, Title, Director, Year_Released, Sales, State_Name)
VALUES (3, 'Toy Adventure 2', 'John Longman', 1999, 11000000, 'Kelantan');

INSERT INTO Movies (Movie_Number, Title, Director, Year_Released, Sales, State_Name)
VALUES (4, 'Beast Inc', 'Peter Doctor', 2001, 9000000, 'Kelantan');

INSERT INTO Movies (Movie_Number, Title, Director, Year_Released, Sales, State_Name)
VALUES (5, 'The Superbs', 'Brad Bitt', 2004, 10000000, 'Kelantan');



---To view Table 1
SELECT *
FROM Movies


----Q1: Which director has directed which movie?
---Q2: When were the movies released?
SELECT director,title, Year_Released FROM Movies;
---Answer Q1: John Longman-Toy Adventure series and A Bugs Tale, Peter Doctor-Beast Inc, Brad Bitt-The Superbs
---Answer Q2: Toy Adventure: 1995, A Bugs Tale: 1998, Toy Adventure 2: 1999, Beast Inc: 2001, The Superbs: 2004

---To view which movie is numbered 4
SELECT movie_number, title FROM Movies 
WHERE movie_number = 4; 
---Movie numbered 4 is Beast Inc

---Q3: Which movies were not released in the years between 2000 and 2010?
SELECT title, Year_Released FROM Movies
WHERE Year_Released BETWEEN 2000 AND 2010;
---Answer Q3: Beast Inc and The Superbs

---Q4: Which movies were not released in the years between 2000 and 2010?
SELECT title, Year_Released FROM Movies
WHERE Year_Released < 2000 OR Year_Released > 2010;
---Answer Q4: Toy Adventure, A Bugs Tale, Toy Adventure 2

---Q5: How many movies are within the same titular franchise?
SELECT title, director FROM Movies 
WHERE title LIKE 'Toy Adventure%';
---Answer Q5: 2 movies were released under the titular franchise Toy Adventure


---Q6: Which movies were directed by the same director?
SELECT title, director FROM movies 
WHERE director = 'Brad Bitt';
---Answer Q6: Eg: The Superbs was directed by Brad Bitt

---Q7: Which movies were not directed by one specific director?
SELECT title, director FROM movies 
WHERE director != 'John Longman';
---Answer Q7: Movies not directed by John Longman are: Beast Inc directed by Peter Doctor, The Superbs directed by Brad Bitt

---Q8: Which were the last four movies released (ordered from most recent to least)?
SELECT title, Year_Released FROM movies
ORDER BY Year_Released  DESC
LIMIT 4;
---Answer Q8: From most recent to least: The Superbs (2004), Beast Inc (2001), Toy Adventure 2 (1999), A Bugs Tale (1998)


---Creating Dataset for Table 2
CREATE TABLE Boxoffice(
Movie_Number INTEGER,
Rating INTEGER 
);


INSERT INTO Boxoffice (Movie_Number, Rating)
VALUES (1, 8.2);

INSERT INTO Boxoffice (Movie_Number, Rating)
VALUES (2, 7.4);

INSERT INTO Boxoffice (Movie_Number, Rating)
VALUES (3, 8.0);

INSERT INTO Boxoffice (Movie_Number, Rating)
VALUES (4, 7.5);

INSERT INTO Boxoffice (Movie_Number, Rating)
VALUES (5, 8.5);

---To view Table 2
SELECT *
FROM boxoffice

---Q9: How are the movies ranked in their ratings (in descending order)?
SELECT title, Rating
FROM Movies
  JOIN boxoffice
    ON Movies.Movie_Number = boxoffice.Movie_Number
ORDER BY rating DESC;
---Answer Q9: Eg: Highest rated movie is The Superbs at a 9, Lowest rated is A Bugs Tale at a 7

---To view the ratings in percentage
SELECT title, rating * 10 AS rating_percent
FROM movies
  JOIN boxoffice
    ON Movies.Movie_Number = boxoffice.Movie_Number;
	
---Q10: How many movies were directed by each director?
SELECT director, COUNT(movie_number) as Num_movies_directed
FROM movies
GROUP BY director;
---Answer Q10: Peter Doctor - 1, John Longman - 3, Brad Bitt - 1

---Q11: What are the total number of sales in Kelantan for each director?
SELECT director, SUM(Sales) as Cumulative_sales_from_all_movies
FROM movies
GROUP BY director;
---Answer Q11: Peter Doctor: $ 9,000,000 ; John Longman: $ 18,000,000, Brad Bitt: $ 10,000,000

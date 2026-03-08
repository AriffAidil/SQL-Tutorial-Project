# SQL-Tutorial-Project
## Project Overview
### As part of my self study, I have practiced basic SQL commands essential to Data Analytics which include some simple SELECT, JOIN and filtering commands. 
## Overall Goals of Project
### To study the sales, ranking of ratings, and the directors of the selected movies released in the Kelantan state within a set time period using dummy data (Note: fictional scenario). 
## Details of Project
### Tools used - PostgreSQL, Reference - SQLBolt Beginner Tutorial
## Key Questions
- Which director has directed which movie?
- When were the movies released?
- Which movies were released in the years between 2000 and 2010?
- Which movies were not released in the years between 2000 and 2010?
- How many movies are within the same titular franchise?
- Which movies were directed by the same director?
- Which movies were not directed by one specific director?
- Which were the last four movies released (ordered from most recent to least)?
- How are the movies ranked in their ratings (in descending order)?
- How many movies were directed by each director?
- What are the total number of sales in Kelantan for each director?

## Dataset  Description
The dummy dataset has two tables. Both tables contain data for 5 movies. Table 1 has the Movie Number, Movie Title, Director, Sales, and State Name. Table 2 has the movie Ratings associated to their Movie Number.
## Data Dictionary
| Column Name    | Description     | Data Type |
|----------------|-----------------|-----------| 
| Movie_Number   | Movie number    | Integer   |
| Title          | Movie name      | Text      |
| Director       | Director's name | Text      |
| Year_Released  | Year of release | Integer   |
| Sales          | Sales ($)       | Integer   |
| State_Name     | State Name      | Text      |
| Rating         | Movie rating    | Integer   |

## SQL Analysis and Queries

### Q1: Which director has directed which movie?
### Q2: When were the movies released?
```sql
SELECT director,title, Year_Released FROM Movies;
---Answer Q1: John Longman-Toy Adventure series and A Bugs Tale, Peter Doctor-Beast Inc, Brad Bitt-The Superbs
---Answer Q2: Toy Adventure: 1995, A Bugs Tale: 1998, Toy Adventure 2: 1999, Beast Inc: 2001, The Superbs: 2004
```

### Q3: Which movies were not released in the years between 2000 and 2010?
```sql
SELECT title, Year_Released FROM Movies
WHERE Year_Released BETWEEN 2000 AND 2010;
---Answer Q3: Beast Inc and The Superbs
```

### Q4: Which movies were not released in the years between 2000 and 2010?
```sql
SELECT title, Year_Released FROM Movies
WHERE Year_Released < 2000 OR Year_Released > 2010;
---Answer Q4: Toy Adventure, A Bugs Tale, Toy Adventure 2
```

### Q5: How many movies are within the same titular franchise?
```sql
SELECT title, director FROM Movies 
WHERE title LIKE 'Toy Adventure%';
---Answer Q5: 2 movies were released under the titular franchise Toy Adventure
```

### Q6: Which movies were directed by the same director?
```sql
SELECT title, director FROM movies 
WHERE director = 'Brad Bitt';
---Answer Q6: Eg: The Superbs was directed by Brad Bit
```

### Q7: Which movies were not directed by one specific director?
```sql
SELECT title, director FROM movies 
WHERE director != 'John Longman';
---Answer Q7: Movies not directed by John Longman are: Beast Inc directed by Peter Doctor, The Superbs directed by Brad Bitt
```

### Q8: Which were the last four movies released (ordered from most recent to least)?
```sql
SELECT title, Year_Released FROM movies
ORDER BY Year_Released  DESC
LIMIT 4;
---Answer Q8: From most recent to least: The Superbs (2004), Beast Inc (2001), Toy Adventure 2 (1999), A Bugs Tale (1998)
```

### Q9: How are the movies ranked in their ratings (in descending order)?
```sql
SELECT title, Rating
FROM Movies
  JOIN boxoffice
    ON Movies.Movie_Number = boxoffice.Movie_Number
ORDER BY rating DESC;
---Answer Q9: Eg: Highest rated movie is The Superbs at a 9, Lowest rated is A Bugs Tale at a 7
```

### Q10: How many movies were directed by each director?
```sql
SELECT director, COUNT(movie_number) as Num_movies_directed
FROM movies
GROUP BY director;
---Answer Q10: Peter Doctor - 1, John Longman - 3, Brad Bitt - 1
```

### Q11: What are the total number of sales in Kelantan for each director?
```sql
SELECT director, SUM(Sales) as Cumulative_sales_from_all_movies
FROM movies
GROUP BY director;
---Answer Q11: Peter Doctor: $ 9,000,000 ; John Longman: $ 18,000,000, Brad Bitt: $ 10,000,000
```

## Key insights
- John Longman directed the most movies out of all 5 movies released in Kelantan from the year 1995 to 2004
- John Longman earned the most sales among the other directors from the year 1995 to 2004
- All 5 selected movies released in Kelantan from the year 1995 to 2004 have are well received (ratings are 7 and above out of 10)
- The highest rated movie is the most recently released
- Both movies in the Toy Adventure series are highly rated (8 out of 10)
- The first and the second movie in the Toy Adventure series are more or less equally well received  (both has an aggregated rating of 8)

## Conclusion
SQL can be used to filter and and performed a combined analysis of data from two different tables using the SELECT and JOIN function, provided that they have a common item in the tables. Analyses such as sum of sales or percentage of certain metrics can also be done using SQL commands.



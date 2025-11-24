USE library_db;

-- 1. Scalar subquery
SELECT 
    name,
    (SELECT COUNT(*) FROM books WHERE books.author_id = authors.author_id) AS total_books
FROM authors;

-- 2. Subquery in WHERE using IN
SELECT title, genre
FROM books
WHERE author_id IN (
    SELECT author_id FROM authors WHERE country = 'United Kingdom'
);

-- 3. EXISTS subquery
SELECT name
FROM members m
WHERE EXISTS (
    SELECT 1 
    FROM borrowed_books b 
    WHERE b.member_id = m.member_id
);

-- 4. Correlated subquery
SELECT title, published_year
FROM books b1
WHERE published_year > (
    SELECT AVG(published_year) FROM books b2 WHERE b1.author_id = b2.author_id
);

-- 5. Subquery inside FROM (derived table)
SELECT author_id, avg_pub_year
FROM (
    SELECT author_id, AVG(published_year) AS avg_pub_year
    FROM books
    GROUP BY author_id
) AS t
WHERE avg_pub_year > 2000;

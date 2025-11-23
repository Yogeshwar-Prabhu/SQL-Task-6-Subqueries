-- Task 6 Subqueries

USE library_db;

-- Authors who have written more than 1 book
SELECT name FROM authors
WHERE author_id IN (
    SELECT author_id FROM books GROUP BY author_id HAVING COUNT(*) > 1
);

-- Books borrowed by members who joined after 2020
SELECT title FROM books
WHERE book_id IN (
    SELECT book_id FROM borrowed_books
    WHERE member_id IN (
        SELECT member_id FROM members WHERE joined_date > '2020-01-01'
    )
);

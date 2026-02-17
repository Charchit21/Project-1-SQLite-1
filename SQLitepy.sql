-- CREATE THE NOMNOM TABLE IF IT DOES NOT EXIST
CREATE TABLE IF NOT EXISTS S147 (
    NAME TEXT,
    NEIGHBOURHOOD TEXT,
    CUISINE TEXT,
    REVIEW REAL,
    PRICE TEXT,
    HEALTH TEXT
);

-- Insert sample data into the nomnom table
INSERT INTO S147 (NAME, NEIGHBOURHOOD, CUISINE, REVIEW, PRICE, HEALTH) VALUES
    ('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$','A'),
    ('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
    ('Pocha', 'Midtown', 'Pizza', 4,'$$$', 'B'),
    ('Lighthouse', 'Queens','Chinese', 3.9, '$','A'),
    ('Minca', 'Chinatown', 'Chinese', 4.6, '$$$', ' '),
    ('Marea', 'Chinatown', 'Chinese', 3.0, '$$', ' '),
    ('Dirty Candy', 'Uptown','Italian', 4.9, '$$$$', 'B'),
    ('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$$', 'A'),
    ('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');
-- Select all records from the nomnom table
SELECT * FROM S147;
-- Select district neighborhoods from the nomnom tanle
SELECT DISTINCT NEIGHBOURHOOD FROM S147;
-- Select distinct cuisines from nomnom tanle
SELECT DISTINCT CUISINE FROM S147;
-- Select all records with a review rating of 4 or higher
SELECT * FROM S147 WHERE REVIEW >= 4;
-- Select *all records where the name contains 'Candy'
SELECT * FROM S147 WHERE NAME LIKE '%Candy%';

-- Select all records where the neighbourhood is Midtown , Downtown, or Chinatown
SELECT * FROM S147
WHERE NEIGHBOURHOOD IN ('Midtown', 'Downtown', 'Chinatown');

--select the top 4 records ordered by review rating in descending order
SELECT * FROM S147 ORDER BY REVIEW DESC LIMIT 2;
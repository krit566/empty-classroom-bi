-- Week 2: SQL practice queries and the SQL Murder Mystery
-- Queries 1 to 10 use the Chinook sample database (a digital music shop).
--   Download: github.com/lerocha/chinook-database (file Chinook_Sqlite.sqlite)
-- The last section uses sql-murder-mystery.db from github.com/NUKnightLab/sql-mysteries
-- Open the matching database in DB Browser for SQLite before running each part.


-- ===== PART A: CHINOOK DATABASE =====

-- Query 1: List all customers from Germany (SELECT + WHERE)
SELECT FirstName, LastName, City, Email
FROM Customer
WHERE Country = 'Germany';

-- Query 2: Find invoices worth more than 15 dollars (SELECT + WHERE)
SELECT InvoiceId, CustomerId, BillingCountry, Total
FROM Invoice
WHERE Total > 15;

-- Query 3: Show the 10 longest tracks, longest first (ORDER BY)
SELECT Name, ROUND(Milliseconds / 60000.0, 1) AS Minutes
FROM Track
ORDER BY Milliseconds DESC
LIMIT 10;

-- Query 4: Count the customers in each country (GROUP BY + COUNT)
SELECT Country, COUNT(*) AS Customers
FROM Customer
GROUP BY Country
ORDER BY Customers DESC, Country;

-- Query 5: Total and average invoice value by country (GROUP BY + SUM, AVG)
SELECT BillingCountry,
       ROUND(SUM(Total), 2) AS TotalSales,
       ROUND(AVG(Total), 2) AS AverageInvoice
FROM Invoice
GROUP BY BillingCountry
ORDER BY TotalSales DESC;

-- Query 6: Countries with total sales above 100 dollars (HAVING)
SELECT BillingCountry, ROUND(SUM(Total), 2) AS TotalSales
FROM Invoice
GROUP BY BillingCountry
HAVING SUM(Total) > 100
ORDER BY TotalSales DESC;

-- Query 7: Show each album with the name of its artist (INNER JOIN)
SELECT Album.Title AS Album, Artist.Name AS Artist
FROM Album
INNER JOIN Artist ON Album.ArtistId = Artist.ArtistId
ORDER BY Artist.Name, Album.Title;

-- Query 8: Top 5 genres by units sold (INNER JOIN on three tables)
SELECT Genre.Name AS Genre, SUM(InvoiceLine.Quantity) AS UnitsSold
FROM InvoiceLine
INNER JOIN Track ON InvoiceLine.TrackId = Track.TrackId
INNER JOIN Genre ON Track.GenreId = Genre.GenreId
GROUP BY Genre.GenreId, Genre.Name
ORDER BY UnitsSold DESC
LIMIT 5;

-- Query 9: Keep every artist, even those with no album (LEFT JOIN)
SELECT Artist.Name AS Artist, COUNT(Album.AlbumId) AS Albums
FROM Artist
LEFT JOIN Album ON Artist.ArtistId = Album.ArtistId
GROUP BY Artist.ArtistId, Artist.Name
ORDER BY Albums, Artist.Name;

-- Query 10: Tracks longer than the average track (subquery)
SELECT Name, ROUND(Milliseconds / 60000.0, 1) AS Minutes
FROM Track
WHERE Milliseconds > (SELECT AVG(Milliseconds) FROM Track)
ORDER BY Milliseconds DESC;


-- ===== PART B: SQL MURDER MYSTERY DATABASE =====

-- Step 1: Read the report for the murder in SQL City on 15 January 2018
SELECT description
FROM crime_scene_report
WHERE date = 20180115 AND type = 'murder' AND city = 'SQL City';

-- Step 2: Read the interviews of the two witnesses
-- Witness 1 lives in the last house on Northwestern Dr, and witness 2 is Annabel on Franklin Ave
SELECT person.name, interview.transcript
FROM person
INNER JOIN interview ON person.id = interview.person_id
WHERE person.id = (SELECT id FROM person
                   WHERE address_street_name = 'Northwestern Dr'
                   ORDER BY address_number DESC LIMIT 1)
   OR (person.name LIKE 'Annabel%' AND person.address_street_name = 'Franklin Ave');

-- Step 3: Find the gunman: gold gym member, bag number 48Z...,
-- plate containing H42W, at the gym on 9 January 2018
SELECT person.id, person.name
FROM person
INNER JOIN get_fit_now_member AS member ON person.id = member.person_id
INNER JOIN get_fit_now_check_in AS checkin ON member.id = checkin.membership_id
INNER JOIN drivers_license AS licence ON person.license_id = licence.id
WHERE member.id LIKE '48Z%'
  AND member.membership_status = 'gold'
  AND checkin.check_in_date = 20180109
  AND licence.plate_number LIKE '%H42W%'
  AND licence.gender = 'male';

-- Step 4: Read the gunman's interview, which describes who hired him
SELECT transcript FROM interview WHERE person_id = 67318;

-- SQL Murder Mystery Solution
-- Find the person who planned the murder: a red-haired woman, 65 to 67 inches tall,
-- who drives a Tesla Model S and went to the SQL Symphony Concert
-- 3 times in December 2017
SELECT person.name, COUNT(*) AS ConcertVisits
FROM person
INNER JOIN drivers_license AS licence ON person.license_id = licence.id
INNER JOIN facebook_event_checkin AS event ON person.id = event.person_id
WHERE licence.gender = 'female'
  AND licence.hair_color = 'red'
  AND licence.height BETWEEN 65 AND 67
  AND licence.car_make = 'Tesla'
  AND licence.car_model = 'Model S'
  AND event.event_name = 'SQL Symphony Concert'
  AND event.date BETWEEN 20171201 AND 20171231
GROUP BY person.id, person.name
HAVING COUNT(*) = 3;

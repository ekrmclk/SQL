-- ==========================================
-- 1. CREATING AND SELECTING A DATABASE
-- ==========================================
CREATE DATABASE IF NOT EXISTS winkel;       -- Creates the 'winkel' database if it does not exist (no error if it already exists)
CREATE DATABASE geoict;                     -- Directly creates the 'geoict' database without checking
USE winkel;                                 -- Activates the created database for subsequent queries

-- ==========================================
-- 2. CREATING TABLES AND DATA TYPES FROM SLIDES
-- ==========================================
CREATE TABLE IF NOT EXISTS kleuren (        -- Creates the 'kleuren' table if it does not exist
    kleurcode TINYINT UNSIGNED PRIMARY KEY, -- Positive integer between 0-255 and Primary Key (PK)
    kleur VARCHAR(30)                       -- Variable-length string up to 30 characters
);

CREATE TABLE IF NOT EXISTS products (       -- Creates the 'products' table if it does not exist
    id INTEGER PRIMARY KEY,                 -- Standard integer (also written as INT) and Primary Key (PK)
    productnaam CHAR(40),                   -- Fixed-length 40-character string (always allocates 40 characters)
    prijs REAL,                             -- Used for floating-point/decimal numbers (e.g., 19.95)
    aanmaak_datum DATE,                     -- Stores date only in year-month-day ('1999-01-05') format
    laatste_update DATETIME,                -- Stores both date and time ('1999-01-05 14:30:00')
    kleurcode TINYINT UNSIGNED              -- Foreign Key (FK) column to be linked to the 'kleuren' table
);

-- ==========================================
-- 3. MODIFYING EXISTING TABLE STRUCTURE (ALTER)
-- ==========================================
ALTER TABLE products ADD COLUMN gewicht REAL;                     -- Adds a new column named 'gewicht' to the table
ALTER TABLE products CHANGE COLUMN productnaam naam VARCHAR(50);  -- Renames an existing column and changes its data type
ALTER TABLE products DROP COLUMN gewicht;                         -- Permanently deletes the 'gewicht' column from the table

-- ==========================================
-- 4. PERMANENT DELETION OPERATIONS (DROP - IRREVERSIBLE)
-- ==========================================
DROP TABLE products;                        -- Completely deletes the 'products' table along with all its data
DROP DATABASE winkel;                       -- Deletes the 'winkel' database along with all its tables

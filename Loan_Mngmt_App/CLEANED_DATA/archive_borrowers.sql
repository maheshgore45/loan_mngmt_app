USE DATABASE PROJECT;

USE SCHEMA CLEANED_DATA;

CREATE OR REPLACE TABLE ARCHIVE_BORROWERS (
    BORROWER_ID STRING,            -- Unique identifier for the borrower
    FIRST_NAME STRING,             -- Borrower's first name
    LAST_NAME STRING,              -- Borrower's last name
    EMAIL STRING,                  -- Borrower's email address
    PHONE NUMBER,                  -- Borrower's phone number (string type to handle various formats)
    SEGMENT STRING,                -- Borrower's segment (e.g., regular, premium, VIP)
    CITY STRING,                   -- Borrower's city
    STATE STRING,                  -- Borrower's state
    EMPLOYMENT_TYPE STRING,        -- Borrower's employment type (e.g., salaried, self-employed)
    COUNTRY STRING,                -- Borrower's country
    DOB DATE,                      -- Borrower's date of birth (use DATE to support date operations)
    UPDATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),          -- Last updated timestamp (DATETIME/TIMESTAMP type)
    LOAD_DATE TIMESTAMP  DEFAULT CURRENT_TIMESTAMP()          -- Timestamp for when the data was loaded (DATETIME/TIMESTAMP type)
);

DESC TABLE ARCHIVE_BORROWERS;

SELECT * FROM ARCHIVE_BORROWERS;

TRUNCATE TABLE ARCHIVE_BORROWERS;
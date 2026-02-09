USE DATABASE PROJECT;

USE SCHEMA QUARANTINE;


CREATE OR REPLACE TABLE BRANCHES_REJECTS (
    BRANCH_ID       VARCHAR(50),       -- Looser length for bad IDs
    BRANCH_NAME     VARCHAR(255),
    REGION          VARCHAR(100),      -- Store raw bad value (e.g. 'sth')
    CITY            VARCHAR(100),
    STATE           VARCHAR(100),      -- Store raw bad value (e.g. 'Tamilnadu')
    COUNTRY         VARCHAR(100),      -- Store raw bad value (e.g. 'IND')
    OPEN_DATE_RAW   VARCHAR(50),       -- Store raw bad date string
    STATUS          VARCHAR(50),
    REJECT_REASON   VARCHAR(2000),     -- Large column for concatenated errors
    ETL_LOAD_DATE   TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

SELECT * FROM BRANCHES_REJECTS;

TRUNCATE TABLE BRANCHES_REJECTS;
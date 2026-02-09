USE DATABASE PROJECT;

USE SCHEMA RAW;

SHOW TABLES;

CREATE OR REPLACE TABLE loan_data (
    LOAN_ID STRING,                 
    BORROWER_ID STRING,            
    BRANCH_ID STRING,              
    LOAN_TYPE STRING,             
    PRINCIPAL_AMOUNT STRING,         
    INTEREST_RATE STRING,           
    TENURE_MONTHS STRING,             
    DISBURSE_DATE STRING,            
    LOAN_STATUS STRING,             
    SECURITY_TYPE STRING,          
    UPDATED_AT STRING           
);

SHOW PIPES;

CREATE OR REPLACE PIPE loan_data_pipe
AUTO_INGEST = True
AS 
COPY INTO loan_data
FROM @raw_stage/loans
ON_ERROR = CONTINUE;

SELECT * FROM loan_data;

alter pipe loan_data_pipe refresh; 

truncate table loan_data;

alter pipe loan_data_pipe set pipe_execution_paused=true;

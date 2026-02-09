USE DATABASE PROJECT;

USE SCHEMA RAW;

CREATE OR REPLACE TABLE borrower_data (
    BORROWER_ID STRING,          
    FIRST_NAME STRING,           
    LAST_NAME STRING,            
    EMAIL STRING,                
    PHONE STRING,                
    SEGMENT STRING,               
    CITY STRING,                  
    STATE STRING,                 
    COUNTRY STRING,              
    DOB STRING,                    
    EMPLOYMENT_TYPE STRING,      
    UPDATED_AT STRING       
);



CREATE OR REPLACE PIPE  borrower_data_pipe
AUTO_INGEST = True
AS 
COPY INTO borrower_data 
from @raw_stage/borrowers
on_error = continue;

SHOW PIPES;

truncate table borrower_data;

select * from borrower_data;

SHOW TABLES;

ALTER PIPE  borrower_data_pipe REFRESH;

alter pipe borrower_data_pipe set pipe_execution_paused=true;




truncate table borrower_data;
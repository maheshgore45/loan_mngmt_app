USE DATABASE PROJECT;

USE SCHEMA RAW;

CREATE OR REPLACE TABLE branch_data (
    BRANCH_ID STRING,         
    BRANCH_NAME STRING,      
    REGION STRING,           
    CITY STRING,              
    STATE STRING,             
    COUNTRY STRING,           
    OPEN_DATE STRING,           
    STATUS STRING             
);

CREATE OR REPLACE PIPE  branch_data_pipe
AUTO_INGEST = True
AS 
COPY INTO branch_data 
from @raw_stage/branches
on_error = continue;

show pipes;
alter pipe branch_data_pipe refresh;

select * from branch_data;

alter pipe branch_data_pipe set pipe_execution_paused=true;
truncate table branch_data;
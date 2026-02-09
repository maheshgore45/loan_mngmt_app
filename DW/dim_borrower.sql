USE DATABASE PROJECT;

USE SCHEMA DW;

CREATE OR REPLACE TABLE DIM_BORROWER (
    SK_BORROWER INT PRIMARY KEY,              
    BORROWER_ID STRING,                        
    NAME STRING,                        
    EMAIL STRING,                              
    PHONE NUMBER,                             
    SEGMENT STRING,                            
    CITY STRING,                               
    STATE STRING,                              
    EMPLOYMENT_TYPE STRING,                    
    DOB DATE,                                  
    EFF_START TIMESTAMP,                       
    EFF_END TIMESTAMP,                         
    IS_CURRENT VARCHAR(5)            
);

select * from dim_borrower;

TRUNCATE TABLE dim_borrower;
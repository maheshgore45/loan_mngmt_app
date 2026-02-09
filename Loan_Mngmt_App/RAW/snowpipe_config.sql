USE DATABASE PROJECT;

USE SCHEMA RAW;

CREATE OR REPLACE STORAGE INTEGRATION s3_int
TYPE = external_stage
STORAGE_PROVIDER = S3
ENABLED = True
STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::498504718091:role/my_new_role'
STORAGE_ALLOWED_LOCATIONS = ('s3://loan-project-bkt/');

DESC STORAGE INTEGRATION S3_INT;

CREATE OR REPLACE FILE FORMAT csv_format
TYPE = csv
FIELD_OPTIONALLY_ENCLOSED_BY = '"'
SKIP_HEADER = 1
FIELD_DELIMITER = ','
RECORD_DELIMITER = '\n'
NULL_IF = ('NULL', 'null')
error_on_column_count_mismatch=false;

CREATE OR REPLACE STAGE raw_stage
URL = 's3://loan-project-bkt/landing/loan_mgmt/'
STORAGE_INTEGRATION = s3_int
FILE_FORMAT = csv_format;

show tables;
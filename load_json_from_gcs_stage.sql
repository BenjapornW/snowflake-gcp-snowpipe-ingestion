use database raw;
use schema gcp;
use role sysadmin;
use warehouse development;

/*
   Stages are synonymous with the idea of folders
   that can be either internal or external.
*/
create or replace stage raw.gcp.gcp
    storage_integration = gcp_integration
    url = 'gcs://<your-gcs-bucket>/'
    directory = ( enable = true);

/* 
    Create a file format so the "copy into"
    command knows how to copy the data.
*/
create or replace file format json
    type = 'json';


-- Create the table to load into.
create or replace table json (
    file_name varchar,
    data variant
);

-- Load the json file from the json folder.
copy into json(file_name,data)
from (
    select 
        metadata$filename,
        $1
    from
        @gcp/json
        (file_format => json)
);


select * from RAW.GCP.JSON
--All schemas
SELECT username AS schema_name 
FROM dba_users 
ORDER BY username;

select * from ADMIN.SAMPLE_FLIGHTS order by ID;

select count(*) from SAMPLE_FLIGHTS;

select unique FLIGHT_ID from ADMIN.SAMPLE_FLIGHTS;

select FLIGHT_ID, count(*) from ADMIN.SAMPLE_FLIGHTS group by FLIGHT_ID;

--Check for duplicate Flight IDs
select FLIGHT_ID, count(*) from ADMIN.SAMPLE_FLIGHTS group by FLIGHT_ID having count(*) > 1;


select * from SAMPLE_FLIGHTS where FLIGHT_ID = 'FL_0215';

select * from SAMPLE_FLIGHTS where IS_INTERNATIONAL = 1;
--All schemas
SELECT username AS schema_name 
FROM dba_users 
ORDER BY username;

-- A. Shape - can use my ddl logs in script
SELECT COUNT(*) FROM SAMPLE_FLIGHTS;
DESC SAMPLE_FLIGHTS;   -- or: SELECT column_name, data_type FROM user_tab_columns WHERE table_name = 'SAMPLE_FLIGHTS';

-- B. Peek
SELECT * FROM SAMPLE_FLIGHTS WHERE ROWNUM <= 5;

-- C. Nulls + cardinality for ALL columns at once. Highlight entire command block to run
BEGIN
  DBMS_STATS.GATHER_TABLE_STATS(USER, 'SAMPLE_FLIGHTS');
END;
/

SELECT column_name, num_distinct, num_nulls
FROM user_tab_col_statistics
WHERE table_name = 'SAMPLE_FLIGHTS'
ORDER BY column_name;

-- D. Numeric describe — one query, all numeric columns stacked
SELECT 'distance_km' AS col, MIN(distance_km) AS min_val, MAX(distance_km) AS max_val,
       ROUND(AVG(distance_km),2) AS avg_val, ROUND(STDDEV(distance_km),2) AS stddev_val
FROM SAMPLE_FLIGHTS
UNION ALL
SELECT 'block_time_min', MIN(block_time_min), MAX(block_time_min),
       ROUND(AVG(block_time_min),2), ROUND(STDDEV(block_time_min),2)
FROM SAMPLE_FLIGHTS
UNION ALL
SELECT 'seat_capacity', MIN(seat_capacity), MAX(seat_capacity),
       ROUND(AVG(seat_capacity),2), ROUND(STDDEV(seat_capacity),2)
FROM SAMPLE_FLIGHTS;

-- E. Categoricals flagged by low num_distinct in step 3
SELECT lane_type, COUNT(*) AS n FROM SAMPLE_FLIGHTS GROUP BY lane_type ORDER BY n DESC;

SELECT is_international, COUNT(*) AS n FROM SAMPLE_FLIGHTS GROUP BY is_international ORDER BY n DESC;

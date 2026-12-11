SELECT COUNT(*) AS missing_coordinates

FROM compound_master
WHERE x_global IS NULL 
   OR y_global IS NULL 
   OR z_global IS NULL;

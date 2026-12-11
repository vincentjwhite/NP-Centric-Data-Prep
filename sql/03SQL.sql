ALTER TABLE compound_master
ADD COLUMN "NP Centric ID" TEXT;
 
-- 2. Populate it with NPC-XXXXXXX using a temporary row number
WITH NumberedRows AS (
    SELECT "Fixed-H InChI", 
           ROW_NUMBER() OVER (ORDER BY "Fixed-H InChI") as row_num
    FROM compound_master)

UPDATE compound_master
SET "NP Centric ID" = 'NPC-' || to_char(NumberedRows.row_num, 'FM0000000')
FROM NumberedRows
WHERE compound_master."Fixed-H InChI" = NumberedRows."Fixed-H InChI";
 
-- 3. Create the unique index so lookups are instant
CREATE UNIQUE INDEX idx_np_centric_id
ON compound_master ("NP Centric ID");

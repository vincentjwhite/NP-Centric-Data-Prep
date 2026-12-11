ALTER TABLE cluster_meshes_lod
ADD COLUMN "density" DOUBLE PRECISION;

UPDATE cluster_meshes_lod cml
SET density = cm.avg_density
FROM (
    SELECT "Cluster Assignment", AVG("global_density_normalized") AS avg_density
    FROM compound_master
    GROUP BY "Cluster Assignment"
) cm
WHERE cml.cluster_id = cm."Cluster Assignment"::INTEGER

DROP TABLE IF EXISTS cluster_statistics;

CREATE TABLE cluster_statistics AS
WITH base_stats AS (
    SELECT 
        "Cluster Assignment" AS cluster_id,
        COUNT(*) AS total_compounds,
        ROUND(AVG("worst_edge_error")::numeric, 4) AS avg_worst_edge_error,
        ROUND(AVG("cluster_stress")::numeric, 4) AS avg_cluster_stress,
        ROUND(AVG("cluster_rmsd")::numeric, 4) AS avg_cluster_rmsd,
	ROUND(AVG("node_infiltrators_raw")::numeric, 2) AS node_infiltrators_raw,
	ROUND(AVG("node_infiltrators_norm")::numeric, 2) AS node_infiltrators_norm,
        ROUND(AVG("cluster_edges_within_5pct")::numeric, 2) AS avg_edges_5pct,
        ROUND(AVG("cluster_edges_within_10pct")::numeric, 2) AS avg_edges_10pct,
        ROUND(AVG("cluster_edges_within_20pct")::numeric, 2) AS avg_edges_20pct,
        ROUND(AVG("cluster_edges_over_20pct")::numeric, 2) AS avg_edges_over_20pct,
        MAX("coplanarity_risk") AS coplanarity_risk,
        ROUND(AVG("Total Atom Count")::numeric, 2) AS avg_total_atoms,
        ROUND(STDDEV("Total Atom Count")::numeric, 2) AS std_total_atoms,
        ROUND(AVG("Heavy Atom Count")::numeric, 2) AS avg_heavy_atoms,
        ROUND(STDDEV("Heavy Atom Count")::numeric, 2) AS std_heavy_atoms,
        ROUND(AVG("Rotatable Bond Count")::numeric, 2) AS avg_rotatable_bonds,
        ROUND(STDDEV("Rotatable Bond Count")::numeric, 2) AS std_rotatable_bonds,
        ROUND(AVG("Chiral Center Count")::numeric, 2) AS avg_chiral_centers,
        ROUND(STDDEV("Chiral Center Count")::numeric, 2) AS std_chiral_centers,
        ROUND(AVG("Aromatic Ring Count")::numeric, 2) AS avg_aromatic_rings,
        ROUND(STDDEV("Aromatic Ring Count")::numeric, 2) AS std_aromatic_rings,
        ROUND(AVG("Hydrogen Bond Donors")::numeric, 2) AS avg_hbd,
        ROUND(STDDEV("Hydrogen Bond Donors")::numeric, 2) AS std_hbd,
        ROUND(AVG("Hydrogen Bond Acceptors")::numeric, 2) AS avg_hba,
        ROUND(STDDEV("Hydrogen Bond Acceptors")::numeric, 2) AS std_hba,
        ROUND(AVG("Fraction sp3 C")::numeric, 3) AS avg_frac_sp3,
        ROUND(STDDEV("Fraction sp3 C")::numeric, 3) AS std_frac_sp3,
        ROUND(AVG("AlogP")::numeric, 2) AS avg_alogp,
        ROUND(STDDEV("AlogP")::numeric, 2) AS std_alogp,
        ROUND(AVG("QED Likeness")::numeric, 3) AS avg_qed,
        ROUND(STDDEV("QED Likeness")::numeric, 3) AS std_qed,
        ROUND(AVG("Ro5 Violations")::numeric, 2) AS avg_ro5,
        ROUND(STDDEV("Ro5 Violations")::numeric, 2) AS std_ro5,
        ROUND(AVG("Topological Polar Surface Area")::numeric, 2) AS avg_tpsa,
        ROUND(STDDEV("Topological Polar Surface Area")::numeric, 2) AS std_tpsa,
        ROUND(AVG("Formal Charge")::numeric, 2) AS avg_formal_charge,
        ROUND(STDDEV("Formal Charge")::numeric, 2) AS std_formal_charge
    FROM compound_master
    WHERE "Cluster Assignment" IS NOT NULL
    GROUP BY "Cluster Assignment"
),
top_scaffolds AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_scaffolds
    FROM (SELECT "Cluster Assignment" AS cluster_id, "Murcko Scaffold" AS val, COUNT(*) AS cnt FROM compound_master WHERE "Murcko Scaffold" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_chem_super AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_chem_superclasses
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("Chemical Super Class", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "Chemical Super Class" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_chem_class AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_chem_classes
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("Chemical Class", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "Chemical Class" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_chem_sub AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_chem_subclasses
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("Chemical Subclass", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "Chemical Subclass" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_dir_parent AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_direct_parents
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("Direct Parent Classification", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "Direct Parent Classification" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_pathways AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_np_pathways
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("NP Pathway", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "NP Pathway" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_np_super AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_np_superclasses
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("NP Super Class", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "NP Super Class" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_np_class AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_np_classes
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("NP Class", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "NP Class" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
),
top_organisms AS (
    SELECT cluster_id, (ARRAY_AGG(val || '|||' || cnt::text ORDER BY cnt DESC))[1:5] AS top_5_organisms
    FROM (SELECT "Cluster Assignment" AS cluster_id, TRIM(unnest(string_to_array("Organism(s)", '|'))) AS val, COUNT(*) AS cnt FROM compound_master WHERE "Organism(s)" IS NOT NULL AND "Cluster Assignment" IS NOT NULL GROUP BY 1, 2) sub GROUP BY cluster_id
)
SELECT 
    b.*, 
    COALESCE(s.top_5_scaffolds, ARRAY[]::text[]) AS top_5_scaffolds,
    COALESCE(cs.top_5_chem_superclasses, ARRAY[]::text[]) AS top_5_chem_superclasses,
    COALESCE(c.top_5_chem_classes, ARRAY[]::text[]) AS top_5_chem_classes,
    COALESCE(csub.top_5_chem_subclasses, ARRAY[]::text[]) AS top_5_chem_subclasses,
    COALESCE(dp.top_5_direct_parents, ARRAY[]::text[]) AS top_5_direct_parents,
    COALESCE(p.top_5_np_pathways, ARRAY[]::text[]) AS top_5_np_pathways,
    COALESCE(nps.top_5_np_superclasses, ARRAY[]::text[]) AS top_5_np_superclasses,
    COALESCE(npc.top_5_np_classes, ARRAY[]::text[]) AS top_5_np_classes,
    COALESCE(o.top_5_organisms, ARRAY[]::text[]) AS top_5_organisms
FROM base_stats b
LEFT JOIN top_scaffolds s ON b.cluster_id = s.cluster_id
LEFT JOIN top_chem_super cs ON b.cluster_id = cs.cluster_id
LEFT JOIN top_chem_class c ON b.cluster_id = c.cluster_id
LEFT JOIN top_chem_sub csub ON b.cluster_id = csub.cluster_id
LEFT JOIN top_dir_parent dp ON b.cluster_id = dp.cluster_id
LEFT JOIN top_pathways p ON b.cluster_id = p.cluster_id
LEFT JOIN top_np_super nps ON b.cluster_id = nps.cluster_id
LEFT JOIN top_np_class npc ON b.cluster_id = npc.cluster_id
LEFT JOIN top_organisms o ON b.cluster_id = o.cluster_id;

ALTER TABLE cluster_statistics ADD PRIMARY KEY (cluster_id);

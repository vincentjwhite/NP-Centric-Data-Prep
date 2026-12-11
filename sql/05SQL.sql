CREATE TABLE IF NOT EXISTS cluster_meshes_lod (
    cluster_id INTEGER PRIMARY KEY,

    -- Tier 4: Centroid for 2D Point Sprites
    tier_4_centroid BYTEA,

    -- Tier 1: Selected/Hero Mesh (30% reduction)
    tier_1_vertices BYTEA,
    tier_1_faces BYTEA,
    tier_1_density BYTEA,
	
	-- Tier 2: Proximity Mesh (80% reduction)
    tier_2_vertices BYTEA,
    tier_2_faces BYTEA,
    tier_2_density BYTEA,
 
    xyz CUBE
);

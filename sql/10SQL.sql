ALTER TABLE cluster_meshes_lod
    ADD COLUMN IF NOT EXISTS tier_1_normals BYTEA,
    ADD COLUMN IF NOT EXISTS tier_1_colors BYTEA,
    ADD COLUMN IF NOT EXISTS tier_2_normals BYTEA,
    ADD COLUMN IF NOT EXISTS tier_2_colors BYTEA;

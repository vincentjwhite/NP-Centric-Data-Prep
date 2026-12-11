#Update user_name to your user

ALTER TABLE cluster_meshes_lod OWNER TO user_name;
GRANT USAGE ON SCHEMA public TO user_name;
GRANT SELECT, INSERT, UPDATE, DELETE ON cluster_meshes_lod TO user_name;
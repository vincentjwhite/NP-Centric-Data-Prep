#Update user_name to your user

ALTER TABLE cluster_statistics OWNER TO user_name;
GRANT USAGE ON SCHEMA public TO user_name;
GRANT SELECT, INSERT, UPDATE, DELETE ON cluster_statistics TO user_name;
#Update user_name to your user

ALTER TABLE compound_master OWNER TO user_name;
GRANT USAGE ON SCHEMA public TO user_name;
GRANT SELECT, INSERT, UPDATE, DELETE ON compound_master TO user_name;


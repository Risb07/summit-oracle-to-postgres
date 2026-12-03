
DROP OWNED BY summit_adf;
DROP ROLE IF EXISTS summit_adf;

-- Create user
CREATE ROLE summit_adf
    LOGIN
    PASSWORD 'summit_adf';

-- Allow connection to database
GRANT CONNECT ON DATABASE summit_db TO summit_adf;

-- Allow the role to create objects in the public schema.
-- CREATE covers tables, views, sequences, types, functions and procedures.
-- USAGE allows access to existing schema objects.
GRANT USAGE, CREATE ON SCHEMA public TO summit_adf;

ALTER ROLE summit_adf SET search_path TO public;


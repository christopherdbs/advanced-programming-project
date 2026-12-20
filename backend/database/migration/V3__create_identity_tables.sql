CREATE TYPE identity.user_role AS ENUM (
    'ADMIN',
    'REGIONAL_PLANNER',
    'PHARMACIST',
    'QUALITY',
    'SUPPLIER',
    'PARTNER'
);

CREATE TYPE identity.user_status AS ENUM (
    'PENDING',
    'ACTIVE',
    'INACTIVE'
);

CREATE TABLE identity.users (
    user_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    email VARCHAR(120) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role identity.user_role NOT NULL,
    status identity.user_status NOT NULL DEFAULT 'PENDING',
    creation_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMPTZ,
    site_id INTEGER,
    supplier_id INTEGER,

    CONSTRAINT fk_user_site
        FOREIGN KEY (site_id)
        REFERENCES organization.sites(site_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_user_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES organization.suppliers(supplier_id)
        ON DELETE RESTRICT
);

CREATE UNIQUE INDEX uq_user_email_lower ON identity.users (LOWER(email));

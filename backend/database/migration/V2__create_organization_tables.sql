BEGIN;

-- =============================================
-- 1. ENUMERATIONS
-- =============================================

CREATE TYPE organization.client_type AS ENUM (
    'PHARMACY',
    'HOSPITAL',
    'ONLINE'
);

-- =============================================
-- 2. SITES
-- =============================================

CREATE TABLE organization.sites (
    site_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    postcode VARCHAR(20) NOT NULL,
    country VARCHAR(2) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,

    CONSTRAINT chk_site_country
        CHECK (country ~ '^[A-Z]{2}$')
);

-- =============================================
-- 3. SUPPLIERS
-- =============================================

CREATE TABLE organization.suppliers (
    supplier_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    supplier_code VARCHAR(20) NOT NULL UNIQUE,
    country VARCHAR(2) NOT NULL,

    CONSTRAINT chk_supplier_country
        CHECK (country ~ '^[A-Z]{2}$')
);

-- =============================================
-- 4. DISTRIBUTION CENTERS
-- =============================================

CREATE TABLE organization.distribution_centers (
    site_id INTEGER PRIMARY KEY,
    capacity INTEGER NOT NULL,
    cold_storage BOOLEAN NOT NULL,

    CONSTRAINT chk_dc_capacity
        CHECK (capacity > 0),

    CONSTRAINT fk_dc_site
        FOREIGN KEY (site_id)
        REFERENCES organization.sites(site_id)
        ON DELETE RESTRICT
);

-- =============================================
-- 5. CLIENTS
-- =============================================

CREATE TABLE organization.clients (
    site_id INTEGER PRIMARY KEY,
    client_type organization.client_type NOT NULL,

    CONSTRAINT fk_client_site
        FOREIGN KEY (site_id)
        REFERENCES organization.sites(site_id)
        ON DELETE RESTRICT
);

COMMIT;
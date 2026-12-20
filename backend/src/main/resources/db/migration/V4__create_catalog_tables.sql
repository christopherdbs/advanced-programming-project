BEGIN;

-- =============================================
-- 1. ENUMERATIONS
-- =============================================

CREATE TYPE catalog.batch_status AS ENUM (
    'AVAILABLE',
    'QUARANTINED',
    'RECALLED'
);

-- =============================================
-- 2. PRODUCTS
-- =============================================

CREATE TABLE catalog.products (
    product_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cip_code VARCHAR(20) NOT NULL UNIQUE,
    temperature_sensitive BOOLEAN NOT NULL DEFAULT FALSE
);

-- =============================================
-- 3. BATCHES
-- =============================================

CREATE TABLE catalog.batches (
    batch_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INTEGER NOT NULL,
    batch_number VARCHAR(50) NOT NULL,
    expiry_date DATE NOT NULL,
    status catalog.batch_status NOT NULL DEFAULT 'AVAILABLE',

    CONSTRAINT fk_batch_product
        FOREIGN KEY (product_id)
        REFERENCES catalog.products(product_id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_product_batch
        UNIQUE (product_id, batch_number)
);

-- =============================================
-- 4. INDEXES
-- =============================================

CREATE INDEX idx_batches_expiry
    ON catalog.batches (expiry_date);

CREATE INDEX idx_batches_product_expiry
    ON catalog.batches (product_id, expiry_date);

CREATE INDEX idx_batches_number
    ON catalog.batches (batch_number);

COMMIT;
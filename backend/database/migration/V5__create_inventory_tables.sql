BEGIN;

-- =============================================
-- 1. STOCKS
-- =============================================

CREATE TABLE inventory.stocks (
    stock_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    site_id INTEGER NOT NULL,
    batch_id INTEGER NOT NULL,

    quantity INTEGER NOT NULL DEFAULT 0,
    threshold INTEGER NOT NULL DEFAULT 0,
    last_update TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Foreign keys

    CONSTRAINT fk_stock_site
        FOREIGN KEY (site_id)
        REFERENCES organization.sites(site_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_stock_batch
        FOREIGN KEY (batch_id)
        REFERENCES catalog.batches(batch_id)
        ON DELETE RESTRICT,

    -- Business constraints

    CONSTRAINT chk_stock_quantity
        CHECK (quantity >= 0),

    CONSTRAINT chk_stock_threshold
        CHECK (threshold >= 0),

    CONSTRAINT uq_stock_site_batch
        UNIQUE (site_id, batch_id)
);

-- =============================================
-- 2. INDEXES
-- =============================================

CREATE INDEX idx_stocks_batch
    ON inventory.stocks (batch_id);

COMMIT;
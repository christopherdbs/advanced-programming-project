BEGIN;

-- =============================================
-- 1. ENUMERATIONS
-- =============================================

CREATE TYPE quality.recall_status AS ENUM (
    'ACTIVE',
    'IN_PROGRESS',
    'COMPLETED'
);

-- =============================================
-- 2. RECALLS
-- =============================================

CREATE TABLE quality.recalls (
    recall_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    batch_id INTEGER NOT NULL,
    triggered_by INTEGER NOT NULL,

    recall_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reason VARCHAR(500) NOT NULL,

    status quality.recall_status NOT NULL DEFAULT 'ACTIVE',

    -- Foreign keys

    CONSTRAINT fk_recall_batch
        FOREIGN KEY (batch_id)
        REFERENCES catalog.batches(batch_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_recall_user
        FOREIGN KEY (triggered_by)
        REFERENCES identity.users(user_id)
        ON DELETE RESTRICT,

    -- Constraints

    CONSTRAINT chk_recall_reason
        CHECK (LENGTH(TRIM(reason)) > 0)
);

-- =============================================
-- 3. INDEXES
-- =============================================

CREATE INDEX idx_recalls_batch
    ON quality.recalls (batch_id);

CREATE INDEX idx_recalls_user
    ON quality.recalls (triggered_by);

CREATE INDEX idx_recalls_status_date
    ON quality.recalls (status, recall_date);

COMMIT;
-- Solvana Pharma | V12 - approved business model changes
-- Requires V1-V11. Run once as solvana_admin on solvana_db.
-- Back up before execution. This migration removes order types and stored recommendations.
-- It never reclassifies a historical courier shipment or fabricates historical movements.
BEGIN;
SET LOCAL ROLE solvana_migration;

-- 1. Reject migration if a removed transport mode is still referenced by shipments.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM logistics.shipments sh
        JOIN logistics.transport_modes tm USING (transport_mode_id)
        WHERE tm.type = 'SPECIALIZED_COURIER'
    ) THEN
        RAISE EXCEPTION 'V12: shipments still reference SPECIALIZED_COURIER. Back up and resolve these records explicitly; for a disposable demo database, reset and load the V12 seed.';
    END IF;
END;
$$;

-- 2. Remove order categorization and persistent alternative recommendations.
ALTER TABLE logistics.orders DROP COLUMN type;
DROP TYPE logistics.order_type;
DROP TABLE logistics.recommendations; -- also removes uq_accepted_recommendation
DROP TYPE logistics.recommendation_status;

-- 3. Restrict transport options to three. PostgreSQL enums cannot drop a value directly.
-- The incoming deliveries view depends on the enum-typed column.
DROP VIEW logistics.v_incoming_deliveries;
DELETE FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER';
ALTER TYPE logistics.transport_type RENAME TO transport_type_old;
CREATE TYPE logistics.transport_type AS ENUM (
    'STANDARD_TRUCK', 'REFRIGERATED_TRUCK', 'AIR_FREIGHT'
);
ALTER TABLE logistics.transport_modes
    ALTER COLUMN type TYPE logistics.transport_type
    USING (type::text::logistics.transport_type);
DROP TYPE logistics.transport_type_old;

CREATE VIEW logistics.v_incoming_deliveries AS
SELECT sh.shipment_id, sh.shipment_number, o.order_id, o.order_number,
       s.site_id AS destination_site_id, s.name AS destination_site_name,
       s.country, tm.type AS transport_type, tm.cold_chain,
       sh.shipment_date, sh.estimated_arrival, sh.status, sh.cost,
       sh.estimated_arrival < CURRENT_TIMESTAMP AS is_delayed
FROM logistics.shipments sh
JOIN logistics.orders o ON sh.order_id = o.order_id
JOIN organization.sites s ON sh.destination_site_id = s.site_id
JOIN logistics.transport_modes tm ON sh.transport_mode_id = tm.transport_mode_id
WHERE sh.status IN ('PLANNED', 'IN_TRANSIT');
GRANT SELECT ON logistics.v_incoming_deliveries TO solvana_app, solvana_readonly;

-- 4. Classify recalls without losing their free-text reasons.
CREATE TYPE quality.recall_type AS ENUM (
    'COLD_CHAIN_BREACH', 'MANUFACTURING_DEFECT', 'CONTAMINATION',
    'PACKAGING_DEFECT', 'REGULATORY_ISSUE', 'OTHER'
);
ALTER TABLE quality.recalls ADD COLUMN recall_type quality.recall_type;
-- Existing reasons require human classification. OTHER is an explicit fallback.
UPDATE quality.recalls SET recall_type = 'OTHER' WHERE recall_type IS NULL;
ALTER TABLE quality.recalls ALTER COLUMN recall_type SET NOT NULL;

CREATE OR REPLACE VIEW quality.v_recall_current_stock AS
SELECT r.recall_id, r.recall_date, r.reason, r.status AS recall_status,
       st.stock_id, st.site_id, st.site_name, st.country,
       st.product_id, st.product_name, st.batch_id, st.batch_number, st.quantity,
       r.recall_type
FROM quality.recalls r
JOIN inventory.v_site_stock st ON r.batch_id = st.batch_id
WHERE st.quantity > 0;

-- 5. Generalize quality alerts; keep nullable foreign keys and V9 integrity.
ALTER TYPE monitoring.alert_type RENAME VALUE 'TEMPERATURE_ISSUE' TO 'QUALITY_ISSUE';
ALTER TABLE monitoring.alerts DROP CONSTRAINT chk_alert_type_source;
ALTER TABLE monitoring.alerts ADD CONSTRAINT chk_alert_type_source CHECK (
    CASE
        WHEN type IN ('LOW_STOCK', 'EXPIRING_BATCH', 'EXPIRED_BATCH')
            THEN stock_id IS NOT NULL
        WHEN type = 'RECALL' THEN recall_id IS NOT NULL
        WHEN type = 'SHIPMENT_DELAY' THEN shipment_id IS NOT NULL
        WHEN type = 'QUALITY_ISSUE' THEN stock_id IS NOT NULL OR shipment_id IS NOT NULL
        ELSE FALSE
    END
);

-- 6. Shipment allocation. Store order_id to enforce same-order membership with FKs.
ALTER TABLE logistics.shipments ADD CONSTRAINT uq_shipment_order
    UNIQUE (shipment_id, order_id);
CREATE TABLE logistics.shipment_stocks (
    shipment_id INTEGER NOT NULL,
    stock_id INTEGER NOT NULL,
    order_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (shipment_id, stock_id),
    CONSTRAINT fk_ss_shipment_order FOREIGN KEY (shipment_id, order_id)
        REFERENCES logistics.shipments (shipment_id, order_id) ON DELETE RESTRICT,
    CONSTRAINT fk_ss_order_stock FOREIGN KEY (order_id, stock_id)
        REFERENCES logistics.order_stocks (order_id, stock_id) ON DELETE RESTRICT,
    CONSTRAINT fk_ss_stock FOREIGN KEY (stock_id)
        REFERENCES inventory.stocks (stock_id) ON DELETE RESTRICT
);
CREATE INDEX idx_shipment_stocks_order_stock ON logistics.shipment_stocks (order_id, stock_id);
CREATE INDEX idx_shipment_stocks_stock ON logistics.shipment_stocks (stock_id);
-- Old allocations cannot be inferred with certainty. No historical allocations are invented.

-- 7. Stock movement ledger. Quantities are positive; type defines direction.
CREATE TYPE inventory.movement_type AS ENUM (
    'OPENING_BALANCE', 'RECEIPT', 'DISPATCH', 'SALE',
    'ADJUSTMENT_IN', 'ADJUSTMENT_OUT'
);
CREATE TABLE inventory.stock_movements (
    movement_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    stock_id INTEGER NOT NULL REFERENCES inventory.stocks(stock_id) ON DELETE RESTRICT,
    movement_type inventory.movement_type NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    movement_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipment_id INTEGER REFERENCES logistics.shipments(shipment_id) ON DELETE RESTRICT,
    performed_by INTEGER REFERENCES identity.users(user_id) ON DELETE RESTRICT,
    reason VARCHAR(500),
    CONSTRAINT chk_opening_balance_source CHECK (
        movement_type <> 'OPENING_BALANCE' OR shipment_id IS NULL
    )
);
CREATE INDEX idx_stock_movements_stock_date ON inventory.stock_movements (stock_id, movement_date);
CREATE INDEX idx_stock_movements_shipment ON inventory.stock_movements (shipment_id);
CREATE INDEX idx_stock_movements_performer ON inventory.stock_movements (performed_by);
CREATE UNIQUE INDEX uq_stock_opening_balance ON inventory.stock_movements (stock_id)
    WHERE movement_type = 'OPENING_BALANCE';

-- Existing stock is recorded as an opening balance, not a fictional historical receipt.
INSERT INTO inventory.stock_movements (stock_id, movement_type, quantity, reason)
SELECT stock_id, 'OPENING_BALANCE', quantity, 'Balance at V12 cutover; earlier movements unknown'
FROM inventory.stocks WHERE quantity > 0;

-- 8. Historical received-site lookup (only documented receipts, including current zero balances).
CREATE VIEW quality.v_batch_received_sites AS
SELECT st.batch_id, b.batch_number, st.site_id, s.name AS site_name, s.country,
       SUM(m.quantity) AS total_received,
       MIN(m.movement_date) AS first_received_at,
       MAX(m.movement_date) AS last_received_at
FROM inventory.stock_movements m
JOIN inventory.stocks st ON st.stock_id = m.stock_id
JOIN catalog.batches b ON b.batch_id = st.batch_id
JOIN organization.sites s ON s.site_id = st.site_id
WHERE m.movement_type = 'RECEIPT'
GROUP BY st.batch_id, b.batch_number, st.site_id, s.name, s.country;

-- 9. V11 follow-up: grant explicitly on new objects; movement ledger is append-only for app.
GRANT SELECT, INSERT, UPDATE ON logistics.shipment_stocks TO solvana_app;
GRANT SELECT, INSERT ON inventory.stock_movements TO solvana_app;
GRANT USAGE ON SEQUENCE inventory.stock_movements_movement_id_seq TO solvana_app;
GRANT SELECT ON quality.v_batch_received_sites TO solvana_app;
-- No additional reporting privileges; no UPDATE/DELETE/TRUNCATE on the movement ledger.

COMMIT;

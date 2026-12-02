BEGIN;

-- =============================================
-- 1. ENUMERATIONS
-- =============================================

CREATE TYPE monitoring.alert_type AS ENUM (
    'LOW_STOCK',
    'EXPIRING_BATCH',
    'EXPIRED_BATCH',
    'RECALL',
    'SHIPMENT_DELAY',
    'TEMPERATURE_ISSUE'
);

CREATE TYPE monitoring.alert_status AS ENUM (
    'OPEN',
    'ACKNOWLEDGED',
    'RESOLVED'
);

-- =============================================
-- 2. ALERTS
-- =============================================

CREATE TABLE monitoring.alerts (
    alert_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    type monitoring.alert_type NOT NULL,
    alert_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    message VARCHAR(500) NOT NULL,
    status monitoring.alert_status NOT NULL DEFAULT 'OPEN',

    stock_id INTEGER,
    shipment_id INTEGER,
    recall_id INTEGER,

    -- Foreign keys

    CONSTRAINT fk_alert_stock
        FOREIGN KEY (stock_id)
        REFERENCES inventory.stocks(stock_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_alert_shipment
        FOREIGN KEY (shipment_id)
        REFERENCES logistics.shipments(shipment_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_alert_recall
        FOREIGN KEY (recall_id)
        REFERENCES quality.recalls(recall_id)
        ON DELETE RESTRICT,

    -- Constraints

    CONSTRAINT chk_alert_message
        CHECK (LENGTH(TRIM(message)) > 0),

    CONSTRAINT chk_alert_source
        CHECK (
            stock_id IS NOT NULL
            OR shipment_id IS NOT NULL
            OR recall_id IS NOT NULL
        )
);

-- =============================================
-- 3. ALERT - USER ASSOCIATION
-- =============================================

CREATE TABLE monitoring.alert_users (
    alert_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,

    PRIMARY KEY (alert_id, user_id),

    CONSTRAINT fk_au_alert
        FOREIGN KEY (alert_id)
        REFERENCES monitoring.alerts(alert_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_au_user
        FOREIGN KEY (user_id)
        REFERENCES identity.users(user_id)
        ON DELETE RESTRICT
);

-- =============================================
-- 4. AUDIT LOGS
-- =============================================

CREATE TABLE monitoring.audit_logs (
    log_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    log_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    action VARCHAR(80) NOT NULL,
    details VARCHAR(500),

    performed_by INTEGER NOT NULL,
    target_user_id INTEGER,

    CONSTRAINT fk_audit_performer
        FOREIGN KEY (performed_by)
        REFERENCES identity.users(user_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_audit_target
        FOREIGN KEY (target_user_id)
        REFERENCES identity.users(user_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_audit_action
        CHECK (LENGTH(TRIM(action)) > 0)
);

-- =============================================
-- 5. INDEXES
-- =============================================

CREATE INDEX idx_alerts_status_date
    ON monitoring.alerts (status, alert_date);

CREATE INDEX idx_alerts_type
    ON monitoring.alerts (type);

CREATE INDEX idx_alerts_stock
    ON monitoring.alerts (stock_id);

CREATE INDEX idx_alerts_shipment
    ON monitoring.alerts (shipment_id);

CREATE INDEX idx_alerts_recall
    ON monitoring.alerts (recall_id);

CREATE INDEX idx_alert_users_user
    ON monitoring.alert_users (user_id);

CREATE INDEX idx_audit_logs_performer
    ON monitoring.audit_logs (performed_by);

CREATE INDEX idx_audit_logs_target
    ON monitoring.audit_logs (target_user_id);

CREATE INDEX idx_audit_logs_date
    ON monitoring.audit_logs (log_date);

COMMIT;
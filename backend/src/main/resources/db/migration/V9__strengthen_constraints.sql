BEGIN;

-- =============================================
-- 1. RECOMMENDATION INTEGRITY
-- =============================================

-- Only one accepted recommendation per shipment

CREATE UNIQUE INDEX uq_accepted_recommendation
    ON logistics.recommendations (shipment_id)
    WHERE status = 'ACCEPTED';


-- =============================================
-- 2. ALERT SOURCE INTEGRITY
-- =============================================

ALTER TABLE monitoring.alerts
ADD CONSTRAINT chk_alert_type_source
CHECK (
    CASE
        WHEN type IN (
            'LOW_STOCK',
            'EXPIRING_BATCH',
            'EXPIRED_BATCH'
        )
            THEN stock_id IS NOT NULL

        WHEN type = 'RECALL'
            THEN recall_id IS NOT NULL

        WHEN type = 'SHIPMENT_DELAY'
            THEN shipment_id IS NOT NULL

        WHEN type = 'TEMPERATURE_ISSUE'
            THEN shipment_id IS NOT NULL
                 OR stock_id IS NOT NULL

        ELSE FALSE
    END
);


-- =============================================
-- 3. AUTOMATIC STOCK UPDATE TIMESTAMP
-- =============================================

CREATE FUNCTION inventory.update_stock_timestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.last_update := statement_timestamp();

    RETURN NEW;
END;
$$;


CREATE TRIGGER trg_stock_last_update
BEFORE UPDATE ON inventory.stocks
FOR EACH ROW
EXECUTE FUNCTION inventory.update_stock_timestamp();


COMMIT;
BEGIN;

-- =============================================
-- 1. USER CONTEXT
-- =============================================

CREATE VIEW identity.v_user_context AS
SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.email,
    u.role,
    u.status,
    u.site_id,
    s.name AS site_name,
    s.country AS site_country,
    s.active AS site_active,
    u.supplier_id,
    sup.name AS supplier_name,
    sup.country AS supplier_country
FROM identity.users u
LEFT JOIN organization.sites s
    ON u.site_id = s.site_id
LEFT JOIN organization.suppliers sup
    ON u.supplier_id = sup.supplier_id;


-- =============================================
-- 2. SITE DETAILS
-- =============================================

CREATE VIEW organization.v_sites_details AS
SELECT
    s.site_id,
    s.name,
    s.address,
    s.postcode,
    s.country,
    s.active,

    CASE
        WHEN dc.site_id IS NOT NULL
             AND c.site_id IS NULL
            THEN 'DISTRIBUTION_CENTER'

        WHEN c.site_id IS NOT NULL
             AND dc.site_id IS NULL
            THEN 'CLIENT'

        ELSE 'INVALID'
    END AS site_type,

    dc.capacity,
    dc.cold_storage,
    c.client_type

FROM organization.sites s
LEFT JOIN organization.distribution_centers dc
    ON s.site_id = dc.site_id
LEFT JOIN organization.clients c
    ON s.site_id = c.site_id;


-- =============================================
-- 3. DETAILED SITE STOCK
-- =============================================

CREATE VIEW inventory.v_site_stock AS
SELECT
    st.stock_id,
    s.site_id,
    s.name AS site_name,
    s.country,
    s.active AS site_active,

    p.product_id,
    p.name AS product_name,
    p.cip_code,
    p.temperature_sensitive,

    b.batch_id,
    b.batch_number,
    b.expiry_date,
    b.status AS batch_status,

    st.quantity,
    st.threshold,
    st.last_update,

    b.expiry_date - CURRENT_DATE AS days_until_expiry

FROM inventory.stocks st
JOIN organization.sites s
    ON st.site_id = s.site_id
JOIN catalog.batches b
    ON st.batch_id = b.batch_id
JOIN catalog.products p
    ON b.product_id = p.product_id;


-- =============================================
-- 4. AVAILABLE STOCK
-- =============================================

CREATE VIEW inventory.v_available_stock AS
SELECT *
FROM inventory.v_site_stock
WHERE batch_status = 'AVAILABLE'
AND expiry_date > CURRENT_DATE
AND quantity > 0
AND site_active = TRUE;


-- =============================================
-- 5. LOW STOCK
-- =============================================

CREATE VIEW inventory.v_low_stock AS
SELECT
    *,
    threshold - quantity AS quantity_shortage
FROM inventory.v_site_stock
WHERE quantity <= threshold
AND site_active = TRUE;


-- =============================================
-- 6. EXPIRING BATCHES
-- =============================================

CREATE VIEW inventory.v_expiring_batches AS
SELECT *
FROM inventory.v_site_stock
WHERE expiry_date > CURRENT_DATE
AND expiry_date <= CURRENT_DATE + 30
AND quantity > 0
AND batch_status = 'AVAILABLE'
AND site_active = TRUE;


-- =============================================
-- 7. INCOMING DELIVERIES
-- =============================================

CREATE VIEW logistics.v_incoming_deliveries AS
SELECT
    sh.shipment_id,
    sh.shipment_number,

    o.order_id,
    o.order_number,

    s.site_id AS destination_site_id,
    s.name AS destination_site_name,
    s.country,

    tm.type AS transport_type,
    tm.cold_chain,

    sh.shipment_date,
    sh.estimated_arrival,
    sh.status,
    sh.cost,

    sh.estimated_arrival < CURRENT_TIMESTAMP AS is_delayed

FROM logistics.shipments sh
JOIN logistics.orders o
    ON sh.order_id = o.order_id
JOIN organization.sites s
    ON sh.destination_site_id = s.site_id
JOIN logistics.transport_modes tm
    ON sh.transport_mode_id = tm.transport_mode_id

WHERE sh.status IN ('PLANNED', 'IN_TRANSIT');


-- =============================================
-- 8. RECALLED CURRENT STOCK
-- =============================================

CREATE VIEW quality.v_recall_current_stock AS
SELECT
    r.recall_id,
    r.recall_date,
    r.reason,
    r.status AS recall_status,

    st.stock_id,
    st.site_id,
    st.site_name,
    st.country,

    st.product_id,
    st.product_name,
    st.batch_id,
    st.batch_number,
    st.quantity

FROM quality.recalls r
JOIN inventory.v_site_stock st
    ON r.batch_id = st.batch_id

WHERE st.quantity > 0;


-- =============================================
-- 9. GLOBAL DASHBOARD
-- =============================================

CREATE VIEW monitoring.v_dashboard AS
SELECT
    (
        SELECT COUNT(*)
        FROM inventory.v_low_stock
    ) AS low_stock_count,

    (
        SELECT COUNT(DISTINCT batch_id)
        FROM inventory.v_expiring_batches
    ) AS expiring_batch_count,

    (
        SELECT COUNT(*)
        FROM logistics.shipments
        WHERE status = 'IN_TRANSIT'
    ) AS active_shipment_count,

    (
        SELECT COUNT(*)
        FROM monitoring.alerts
        WHERE status = 'OPEN'
    ) AS open_alert_count;

COMMIT;
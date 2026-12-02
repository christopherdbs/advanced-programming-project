BEGIN;

-- =============================================
-- 1. TECHNICAL ROLES
-- =============================================

CREATE ROLE solvana_migration
    NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;

CREATE ROLE solvana_app
    NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;

CREATE ROLE solvana_readonly
    NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;


-- =============================================
-- 2. DATABASE ACCESS
-- =============================================

REVOKE CONNECT, TEMPORARY
    ON DATABASE solvana_db FROM PUBLIC;

GRANT CONNECT ON DATABASE solvana_db
    TO solvana_migration, solvana_app, solvana_readonly;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;


-- =============================================
-- 3. MIGRATION ROLE - OWNERSHIP
-- =============================================

-- Schema ownership

ALTER SCHEMA organization OWNER TO solvana_migration;
ALTER SCHEMA identity OWNER TO solvana_migration;
ALTER SCHEMA catalog OWNER TO solvana_migration;
ALTER SCHEMA inventory OWNER TO solvana_migration;
ALTER SCHEMA logistics OWNER TO solvana_migration;
ALTER SCHEMA quality OWNER TO solvana_migration;
ALTER SCHEMA monitoring OWNER TO solvana_migration;

-- Organization tables

ALTER TABLE organization.sites OWNER TO solvana_migration;
ALTER TABLE organization.suppliers OWNER TO solvana_migration;
ALTER TABLE organization.clients OWNER TO solvana_migration;
ALTER TABLE organization.distribution_centers OWNER TO solvana_migration;

-- Identity tables

ALTER TABLE identity.users OWNER TO solvana_migration;

-- Catalog tables

ALTER TABLE catalog.products OWNER TO solvana_migration;
ALTER TABLE catalog.batches OWNER TO solvana_migration;

-- Inventory tables

ALTER TABLE inventory.stocks OWNER TO solvana_migration;

-- Logistics tables

ALTER TABLE logistics.orders OWNER TO solvana_migration;
ALTER TABLE logistics.order_suppliers OWNER TO solvana_migration;
ALTER TABLE logistics.order_stocks OWNER TO solvana_migration;
ALTER TABLE logistics.shipments OWNER TO solvana_migration;
ALTER TABLE logistics.recommendations OWNER TO solvana_migration;
ALTER TABLE logistics.transport_modes OWNER TO solvana_migration;

-- Quality tables

ALTER TABLE quality.recalls OWNER TO solvana_migration;

-- Monitoring tables

ALTER TABLE monitoring.alerts OWNER TO solvana_migration;
ALTER TABLE monitoring.alert_users OWNER TO solvana_migration;
ALTER TABLE monitoring.audit_logs OWNER TO solvana_migration;

-- Enumeration ownership

ALTER TYPE organization.client_type OWNER TO solvana_migration;

ALTER TYPE identity.user_role OWNER TO solvana_migration;
ALTER TYPE identity.user_status OWNER TO solvana_migration;

ALTER TYPE catalog.batch_status OWNER TO solvana_migration;

ALTER TYPE logistics.order_type OWNER TO solvana_migration;
ALTER TYPE logistics.order_status OWNER TO solvana_migration;
ALTER TYPE logistics.shipment_status OWNER TO solvana_migration;
ALTER TYPE logistics.transport_type OWNER TO solvana_migration;
ALTER TYPE logistics.recommendation_status OWNER TO solvana_migration;

ALTER TYPE quality.recall_status OWNER TO solvana_migration;

ALTER TYPE monitoring.alert_type OWNER TO solvana_migration;
ALTER TYPE monitoring.alert_status OWNER TO solvana_migration;

-- Function ownership

ALTER FUNCTION inventory.update_stock_timestamp()
    OWNER TO solvana_migration;

-- View ownership

ALTER VIEW identity.v_user_context OWNER TO solvana_migration;
ALTER VIEW organization.v_sites_details OWNER TO solvana_migration;

ALTER VIEW inventory.v_site_stock OWNER TO solvana_migration;
ALTER VIEW inventory.v_available_stock OWNER TO solvana_migration;
ALTER VIEW inventory.v_low_stock OWNER TO solvana_migration;
ALTER VIEW inventory.v_expiring_batches OWNER TO solvana_migration;

ALTER VIEW logistics.v_incoming_deliveries OWNER TO solvana_migration;
ALTER VIEW quality.v_recall_current_stock OWNER TO solvana_migration;
ALTER VIEW monitoring.v_dashboard OWNER TO solvana_migration;


-- =============================================
-- 4. APPLICATION ROLE
-- =============================================

-- Access to business schemas

GRANT USAGE ON SCHEMA
    organization,
    identity,
    catalog,
    inventory,
    logistics,
    quality,
    monitoring
TO solvana_app;

-- Read access to existing tables and views

GRANT SELECT ON ALL TABLES IN SCHEMA
    organization,
    identity,
    catalog,
    inventory,
    logistics,
    quality,
    monitoring
TO solvana_app;

-- Write access to operational tables

GRANT INSERT, UPDATE ON
    organization.sites,
    organization.suppliers,
    organization.clients,
    organization.distribution_centers,
    identity.users,
    catalog.products,
    catalog.batches,
    inventory.stocks,
    logistics.orders,
    logistics.order_suppliers,
    logistics.order_stocks,
    logistics.shipments,
    logistics.recommendations,
    logistics.transport_modes,
    quality.recalls,
    monitoring.alerts,
    monitoring.alert_users
TO solvana_app;

-- Access to existing ID sequences

GRANT USAGE ON ALL SEQUENCES IN SCHEMA
    organization,
    identity,
    catalog,
    inventory,
    logistics,
    quality,
    monitoring
TO solvana_app;


-- =============================================
-- 5. AUDIT LOG PROTECTION
-- =============================================

GRANT INSERT ON monitoring.audit_logs
    TO solvana_app;

REVOKE UPDATE, DELETE, TRUNCATE
    ON monitoring.audit_logs
    FROM solvana_app;


-- =============================================
-- 6. READ-ONLY REPORTING ROLE
-- =============================================

GRANT USAGE ON SCHEMA
    organization,
    inventory,
    logistics,
    monitoring
TO solvana_readonly;

-- Explicit access to selected business views only

GRANT SELECT ON
    organization.v_sites_details,
    inventory.v_site_stock,
    inventory.v_available_stock,
    inventory.v_low_stock,
    inventory.v_expiring_batches,
    logistics.v_incoming_deliveries,
    monitoring.v_dashboard
TO solvana_readonly;


COMMIT;
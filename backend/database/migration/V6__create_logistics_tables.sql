BEGIN;

-- =============================================
-- 1. ENUMERATIONS
-- =============================================

CREATE TYPE logistics.order_type AS ENUM (
    'STANDARD',
    'REPLENISHMENT',
    'EMERGENCY'
);

CREATE TYPE logistics.order_status AS ENUM (
    'PENDING',
    'CONFIRMED',
    'COMPLETED',
    'CANCELLED'
);

CREATE TYPE logistics.shipment_status AS ENUM (
    'PLANNED',
    'IN_TRANSIT',
    'DELIVERED',
    'CANCELLED'
);

CREATE TYPE logistics.transport_type AS ENUM (
    'STANDARD_TRUCK',
    'REFRIGERATED_TRUCK',
    'AIR_FREIGHT',
    'SPECIALIZED_COURIER'
);

CREATE TYPE logistics.recommendation_status AS ENUM (
    'PENDING',
    'ACCEPTED',
    'REJECTED'
);

-- =============================================
-- 2. TRANSPORT MODES
-- =============================================

CREATE TABLE logistics.transport_modes (
    transport_mode_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    type logistics.transport_type NOT NULL,
    cold_chain BOOLEAN NOT NULL DEFAULT FALSE
);

-- =============================================
-- 3. ORDERS
-- =============================================

CREATE TABLE logistics.orders (
    order_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_number VARCHAR(20) NOT NULL UNIQUE,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,

    type logistics.order_type NOT NULL,
    status logistics.order_status NOT NULL DEFAULT 'PENDING'
);

-- =============================================
-- 4. ORDER - SUPPLIER ASSOCIATION
-- =============================================

CREATE TABLE logistics.order_suppliers (
    order_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,

    PRIMARY KEY (order_id, supplier_id),

    CONSTRAINT fk_os_order
        FOREIGN KEY (order_id)
        REFERENCES logistics.orders(order_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_os_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES organization.suppliers(supplier_id)
        ON DELETE RESTRICT
);

-- =============================================
-- 5. ORDER - STOCK ASSOCIATION
-- =============================================

CREATE TABLE logistics.order_stocks (
    order_id INTEGER NOT NULL,
    stock_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,

    PRIMARY KEY (order_id, stock_id),

    CONSTRAINT fk_ost_order
        FOREIGN KEY (order_id)
        REFERENCES logistics.orders(order_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_ost_stock
        FOREIGN KEY (stock_id)
        REFERENCES inventory.stocks(stock_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_order_stock_quantity
        CHECK (quantity > 0)
);

-- =============================================
-- 6. SHIPMENTS
-- =============================================

CREATE TABLE logistics.shipments (
    shipment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipment_number VARCHAR(20) NOT NULL UNIQUE,

    order_id INTEGER NOT NULL,
    destination_site_id INTEGER NOT NULL,
    transport_mode_id INTEGER NOT NULL,

    shipment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    estimated_arrival TIMESTAMPTZ NOT NULL,

    status logistics.shipment_status NOT NULL DEFAULT 'PLANNED',
    cost NUMERIC(12, 2) NOT NULL,

    CONSTRAINT fk_shipment_order
        FOREIGN KEY (order_id)
        REFERENCES logistics.orders(order_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_shipment_destination
        FOREIGN KEY (destination_site_id)
        REFERENCES organization.sites(site_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_shipment_transport
        FOREIGN KEY (transport_mode_id)
        REFERENCES logistics.transport_modes(transport_mode_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_shipment_cost
        CHECK (cost >= 0)
);

-- =============================================
-- 7. RECOMMENDATIONS
-- =============================================

CREATE TABLE logistics.recommendations (
    recommendation_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    shipment_id INTEGER NOT NULL,
    transport_mode_id INTEGER NOT NULL,
    reviewed_by INTEGER,

    estimated_cost NUMERIC(12, 2) NOT NULL,
    estimated_delay INTEGER NOT NULL,
    cold_chain_ok BOOLEAN NOT NULL,

    status logistics.recommendation_status NOT NULL DEFAULT 'PENDING',

    CONSTRAINT fk_recommendation_shipment
        FOREIGN KEY (shipment_id)
        REFERENCES logistics.shipments(shipment_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_recommendation_transport
        FOREIGN KEY (transport_mode_id)
        REFERENCES logistics.transport_modes(transport_mode_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_recommendation_reviewer
        FOREIGN KEY (reviewed_by)
        REFERENCES identity.users(user_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_recommendation_cost
        CHECK (estimated_cost >= 0),

    CONSTRAINT chk_recommendation_delay
        CHECK (estimated_delay >= 0)
);

-- =============================================
-- 8. INDEXES
-- =============================================

CREATE INDEX idx_orders_status
    ON logistics.orders (status);

CREATE INDEX idx_order_suppliers_supplier
    ON logistics.order_suppliers (supplier_id);

CREATE INDEX idx_order_stocks_stock
    ON logistics.order_stocks (stock_id);

CREATE INDEX idx_shipments_order
    ON logistics.shipments (order_id);

CREATE INDEX idx_shipments_destination_status
    ON logistics.shipments (destination_site_id, status);

CREATE INDEX idx_shipments_arrival
    ON logistics.shipments (estimated_arrival);

CREATE INDEX idx_shipments_transport
    ON logistics.shipments (transport_mode_id);

CREATE INDEX idx_recommendations_shipment
    ON logistics.recommendations (shipment_id);

CREATE INDEX idx_recommendations_transport
    ON logistics.recommendations (transport_mode_id);

CREATE INDEX idx_recommendations_reviewer
    ON logistics.recommendations (reviewed_by);

COMMIT;
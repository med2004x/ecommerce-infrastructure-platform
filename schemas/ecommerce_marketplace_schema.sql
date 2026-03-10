CREATE TABLE sellers (
    seller_id UUID PRIMARY KEY,
    legal_name TEXT NOT NULL,
    settlement_currency TEXT NOT NULL,
    payout_schedule TEXT NOT NULL,
    status TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    seller_id UUID NOT NULL REFERENCES sellers(seller_id),
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    category_path TEXT NOT NULL,
    brand_name TEXT,
    status TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE seller_skus (
    sku_id UUID PRIMARY KEY,
    product_id UUID NOT NULL REFERENCES products(product_id),
    seller_id UUID NOT NULL REFERENCES sellers(seller_id),
    sku_code TEXT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    currency_code TEXT NOT NULL,
    fulfillment_mode TEXT NOT NULL,
    listing_status TEXT NOT NULL,
    UNIQUE (seller_id, sku_code)
);

CREATE TABLE inventory_snapshots (
    sku_id UUID PRIMARY KEY REFERENCES seller_skus(sku_id),
    on_hand_quantity INTEGER NOT NULL,
    reserved_quantity INTEGER NOT NULL DEFAULT 0,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE inventory_reservations (
    reservation_id UUID PRIMARY KEY,
    order_line_id UUID NOT NULL,
    sku_id UUID NOT NULL REFERENCES seller_skus(sku_id),
    reserved_quantity INTEGER NOT NULL,
    status TEXT NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX inventory_reservations_active_idx
    ON inventory_reservations (sku_id, expires_at)
    WHERE status = 'held';

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    buyer_id UUID NOT NULL,
    order_status TEXT NOT NULL,
    currency_code TEXT NOT NULL,
    subtotal_amount NUMERIC(12,2) NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE order_lines (
    order_line_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id),
    seller_id UUID NOT NULL REFERENCES sellers(seller_id),
    sku_id UUID NOT NULL REFERENCES seller_skus(sku_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    fulfillment_status TEXT NOT NULL
);

CREATE INDEX order_lines_order_seller_idx
    ON order_lines (order_id, seller_id);

CREATE TABLE payment_intents (
    payment_intent_id UUID PRIMARY KEY,
    order_id UUID NOT NULL UNIQUE REFERENCES orders(order_id),
    provider_name TEXT NOT NULL,
    authorization_status TEXT NOT NULL,
    capture_status TEXT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY,
    order_line_id UUID NOT NULL REFERENCES order_lines(order_line_id),
    seller_id UUID NOT NULL REFERENCES sellers(seller_id),
    carrier_code TEXT,
    tracking_number TEXT,
    shipment_status TEXT NOT NULL,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ
);

CREATE TABLE ledger_entries (
    ledger_entry_id UUID PRIMARY KEY,
    seller_id UUID REFERENCES sellers(seller_id),
    order_id UUID REFERENCES orders(order_id),
    payment_intent_id UUID REFERENCES payment_intents(payment_intent_id),
    entry_type TEXT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    currency_code TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE payout_runs (
    payout_run_id UUID PRIMARY KEY,
    seller_id UUID NOT NULL REFERENCES sellers(seller_id),
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    gross_amount NUMERIC(12,2) NOT NULL,
    fee_amount NUMERIC(12,2) NOT NULL,
    net_amount NUMERIC(12,2) NOT NULL,
    status TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMPTZ
);

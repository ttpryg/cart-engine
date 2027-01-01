-- CartEngine Database Schema (SQLite)

CREATE TABLE IF NOT EXISTS carts (
    id VARCHAR(30) NOT NULL PRIMARY KEY,
    user_id INTEGER NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    currency VARCHAR(3) NOT NULL DEFAULT 'IDR',
    metadata TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS cart_items (
    id VARCHAR(30) NOT NULL PRIMARY KEY,
    cart_id VARCHAR(30) NOT NULL,
    item_type VARCHAR(50) NOT NULL,
    item_id VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    unit_price DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    quantity DECIMAL(10, 2) NOT NULL DEFAULT 1.00,
    attributes TEXT NULL,
    metadata TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_items_cart FOREIGN KEY (cart_id) REFERENCES carts(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS cart_conditions (
    id VARCHAR(30) NOT NULL PRIMARY KEY,
    cart_id VARCHAR(30) NOT NULL,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(30) NOT NULL,
    target VARCHAR(20) NOT NULL DEFAULT 'cart',
    item_id VARCHAR(100) NULL,
    value VARCHAR(50) NOT NULL,
    attributes TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_conditions_cart FOREIGN KEY (cart_id) REFERENCES carts(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_user_id ON carts(user_id);
CREATE INDEX IF NOT EXISTS idx_status ON carts(status);
CREATE INDEX IF NOT EXISTS idx_cart_item_lookup ON cart_items(cart_id, item_type, item_id);
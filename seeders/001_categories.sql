-- ==========================================
-- SEEDER 001: CATEGORIES
-- Table: categories
-- Dependencies: none
-- ==========================================

INSERT INTO categories (name, description)
VALUES
    ('Electronics', 'Electronic components, peripherals, and computing hardware'),
    ('Office Supplies', 'Everyday stationery, paper products, and desk accessories'),
    ('Furniture', 'Ergonomic desks, chairs, and storage units'),
    ('Networking', 'Routers, switches, cables, and wireless access points'),
    ('Packaging & Shipping', 'Boxes, bubble wrap, tape, and shipping labels')
ON CONFLICT (name) DO NOTHING;

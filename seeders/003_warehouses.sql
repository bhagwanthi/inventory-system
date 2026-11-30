-- ==========================================
-- SEEDER 003: WAREHOUSES
-- Table: warehouses
-- Dependencies: none
-- ==========================================

INSERT INTO warehouses (name, location)
VALUES
    ('Main Distribution Center', '1000 Logistics Ave, Dallas, TX 75201'),
    ('West Coast Hub', '2450 Pacific Port Rd, Oakland, CA 94607'),
    ('East Coast Depot', '390 Atlantic Freight Way, Edison, NJ 08817')
ON CONFLICT (name) DO NOTHING;

-- ==========================================
-- SEEDER 002: SUPPLIERS
-- Table: suppliers
-- Dependencies: none
-- ==========================================

INSERT INTO suppliers (name, email, phone, address)
VALUES
    ('Apex Tech Distributors', 'orders@apextech.example.com', '+1-555-0101', '420 Silicon Way, San Jose, CA 95134'),
    ('Metro Office Wholesale', 'sales@metrooffice.example.com', '+1-555-0102', '88 Commerce Blvd, Chicago, IL 60607'),
    ('ErgoSpace Furnishings', 'supply@ergospace.example.com', '+1-555-0103', '150 Industrial Pkwy, Austin, TX 78745'),
    ('SwiftPack Logistics Supply', 'support@swiftpack.example.com', '+1-555-0104', '710 Harbor Rd, Newark, NJ 07114')
ON CONFLICT (email) DO NOTHING;

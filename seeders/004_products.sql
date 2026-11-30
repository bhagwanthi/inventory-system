-- ==========================================
-- SEEDER 004: PRODUCTS
-- Table: products
-- Dependencies: categories, suppliers
-- ==========================================

INSERT INTO products (name, sku, category_id, supplier_id, unit_price, description)
SELECT
    v.name,
    v.sku,
    c.id AS category_id,
    s.id AS supplier_id,
    v.unit_price,
    v.description
FROM (
    VALUES
        ('Wireless Ergonomic Mouse',            'ELEC-1001', 'Electronics',          'orders@apextech.example.com',    29.99::NUMERIC(12,2), '2.4GHz and Bluetooth rechargeable ergonomic mouse'),
        ('Mechanical Keyboard TKL',             'ELEC-1002', 'Electronics',          'orders@apextech.example.com',    79.50::NUMERIC(12,2), 'Tenkeyless mechanical keyboard with tactile switches'),
        ('27-inch 4K IPS Monitor',              'ELEC-1003', 'Electronics',          'orders@apextech.example.com',   349.00::NUMERIC(12,2), 'UHD 3840x2160 IPS display with USB-C power delivery'),
        ('24-Port Gigabit Switch',              'NETW-2001', 'Networking',           'orders@apextech.example.com',   189.00::NUMERIC(12,2), 'Rackmount managed 24-port Gigabit Ethernet switch'),
        ('Cat6 Ethernet Cable (300m Roll)',     'NETW-2002', 'Networking',           'orders@apextech.example.com',   115.00::NUMERIC(12,2), 'Unshielded twisted pair Cat6 bulk cable spool'),
        ('A4 Copy Paper (5000 Sheets Case)',    'OFFC-3001', 'Office Supplies',      'sales@metrooffice.example.com',  42.00::NUMERIC(12,2), '80gsm bright white multipurpose printing paper'),
        ('Thermal Shipping Labels (1000/Roll)', 'OFFC-3002', 'Office Supplies',      'sales@metrooffice.example.com',  18.50::NUMERIC(12,2), '4x6 inch direct thermal adhesive shipping labels'),
        ('Standing Desk Frame Dual-Motor',      'FURN-4001', 'Furniture',            'supply@ergospace.example.com',  420.00::NUMERIC(12,2), 'Height-adjustable steel desk frame with memory preset'),
        ('Ergonomic Mesh Office Chair',         'FURN-4002', 'Furniture',            'supply@ergospace.example.com',  265.00::NUMERIC(12,2), 'Breathable mesh task chair with adjustable lumbar support'),
        ('Heavy-Duty Corrugated Box (25-Pack)', 'PACK-5001', 'Packaging & Shipping', 'support@swiftpack.example.com',  34.75::NUMERIC(12,2), '18x14x12 inch double-wall corrugated shipping cartons')
) AS v(name, sku, category_name, supplier_email, unit_price, description)
JOIN categories c ON c.name = v.category_name
JOIN suppliers  s ON s.email = v.supplier_email
ON CONFLICT (sku) DO NOTHING;

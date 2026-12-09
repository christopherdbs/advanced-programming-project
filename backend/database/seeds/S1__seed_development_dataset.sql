-- Solvana Pharma | Development seed (V1-V11 required)
-- All names, addresses, identifiers and business records are fictional.
-- INSTALLATION: database/seeds/S1__seed_development_dataset.sql.
-- 1. Apply V1 through V11 to the local development database solvana_db.
-- 2. Connect as solvana_admin using SQLTools or psql.
-- 3. Run this entire file as one transaction, on an empty database.
-- 4. After COMMIT: SELECT * FROM monitoring.v_dashboard;
-- 5. Confirm the 18 table counts (checked below before COMMIT).
-- No schema changes. Do not execute again on a populated database.
-- Email domain .example is reserved; names and organizations are invented.
-- City and postcode references are illustrative; street addresses are synthetic.
-- Product names represent common generic medicines; identifiers are not real CIP codes.
-- Never run in production. Dates are relative to execution time.
-- Demo password for fictional users: SolvanaDemo!2026 (bcrypt, cost 12).
-- Each account has a distinct randomly generated bcrypt salt and hash.
-- The shared demo password is for local development only; never use in production.
-- For Spring Security DelegatingPasswordEncoder, add {bcrypt} prefix if required.
BEGIN;

-- Abort rather than duplicate or overwrite any existing business data.
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM organization.sites)
       OR EXISTS (SELECT 1 FROM organization.distribution_centers)
       OR EXISTS (SELECT 1 FROM organization.clients)
       OR EXISTS (SELECT 1 FROM organization.suppliers)
       OR EXISTS (SELECT 1 FROM identity.users)
       OR EXISTS (SELECT 1 FROM catalog.products)
       OR EXISTS (SELECT 1 FROM catalog.batches)
       OR EXISTS (SELECT 1 FROM inventory.stocks)
       OR EXISTS (SELECT 1 FROM logistics.transport_modes)
       OR EXISTS (SELECT 1 FROM logistics.orders)
       OR EXISTS (SELECT 1 FROM logistics.order_suppliers)
       OR EXISTS (SELECT 1 FROM logistics.order_stocks)
       OR EXISTS (SELECT 1 FROM logistics.shipments)
       OR EXISTS (SELECT 1 FROM logistics.recommendations)
       OR EXISTS (SELECT 1 FROM quality.recalls)
       OR EXISTS (SELECT 1 FROM monitoring.alerts)
       OR EXISTS (SELECT 1 FROM monitoring.alert_users)
       OR EXISTS (SELECT 1 FROM monitoring.audit_logs) THEN
        RAISE EXCEPTION 'Seed requires all 18 business tables to be empty. No data inserted.';
    END IF;
END;
$$;


-- S1 | Organization

INSERT INTO organization.sites (name, address, postcode, country, active)
VALUES
    ('Solvana Logistics Lyon', '18 avenue des Aulnes, Lyon', '69007', 'FR', TRUE),
    ('Solvana Logistics Frankfurt', '24 Lindenbogen, Frankfurt am Main', '60314', 'DE', TRUE),
    ('Pharmacie des Tilleuls', '12 rue des Jardins, Paris', '75012', 'FR', TRUE),
    ('Pharmacie du Val Fleuri', '8 allée des Érables, Lyon', '69003', 'FR', TRUE),
    ('Pharmacie des Cimes', '16 avenue des Mélèzes, Grenoble', '38000', 'FR', TRUE),
    ('Centre Hospitalier des Rives', '42 boulevard des Amandiers, Annecy', '74000', 'FR', TRUE),
    ('Solvana Santé en Ligne France', '9 rue des Ateliers, Nantes', '44000', 'FR', TRUE),
    ('Apotheke Lindenhain', '11 Birkenbogen, Berlin', '10115', 'DE', TRUE),
    ('Apotheke Sonnenfeld', '26 Ahornweg, Frankfurt am Main', '60316', 'DE', TRUE),
    ('Apotheke Morgenstern', '7 Wiesenring, Hamburg', '20095', 'DE', TRUE),
    ('Klinikum Silberhain', '38 Kastanienbogen, München', '80331', 'DE', TRUE),
    ('Solvana Gesundheitsversand', '15 Buchenring, Köln', '50667', 'DE', TRUE),
    ('Willowmere Pharmacy', '12 Willowmere Lane, Dublin', 'D02', 'IE', TRUE),
    ('Cedarbrook Pharmacy', '8 Cedarbrook Walk, Cork', 'T12', 'IE', TRUE),
    ('Silverfern Pharmacy', '19 Fernbank Crescent, Galway', 'H91', 'IE', TRUE),
    ('Oakridge Medical Centre', '31 Oakridge Avenue, Limerick', 'V94', 'IE', TRUE),
    ('Solvana Health Direct Ireland', '6 Hazelbridge Park, Dublin', 'D04', 'IE', TRUE),
    ('Farmacia dei Gelsi', '14 via dei Gelsi, Milano', '20121', 'IT', TRUE),
    ('Farmacia Valle Serena', '23 via delle Ginestre, Torino', '10121', 'IT', TRUE),
    ('Farmacia del Borgo Verde', '8 via degli Olmi, Bologna', '40121', 'IT', TRUE),
    ('Ospedale Aurora delle Colline', '35 viale dei Cipressi, Roma', '00184', 'IT', TRUE),
    ('Solvana Salute Online Italia', '17 via delle Betulle, Firenze', '50122', 'IT', TRUE),
    ('Farmacia Valle Claro', '12 calle de los Almendros, Madrid', '28001', 'ES', TRUE),
    ('Farmacia Brisa del Mar', '25 calle de las Adelfas, Barcelona', '08003', 'ES', TRUE),
    ('Farmacia Sendero Verde', '9 calle de los Olivos, Valencia', '46001', 'ES', TRUE),
    ('Hospital Monte Azul', '43 avenida de los Abedules, Sevilla', '41001', 'ES', TRUE),
    ('Solvana Salud en Línea España', '16 calle de las Acacias, Bilbao', '48001', 'ES', FALSE);


INSERT INTO organization.distribution_centers (site_id, capacity, cold_storage)
VALUES
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), 50000, TRUE),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), 35000, FALSE);


INSERT INTO organization.clients (site_id, client_type)
VALUES
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives'), 'HOSPITAL'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France'), 'ONLINE'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain'), 'HOSPITAL'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Gesundheitsversand'), 'ONLINE'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Oakridge Medical Centre'), 'HOSPITAL'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Health Direct Ireland'), 'ONLINE'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Serena'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia del Borgo Verde'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Ospedale Aurora delle Colline'), 'HOSPITAL'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salute Online Italia'), 'ONLINE'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Brisa del Mar'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Sendero Verde'), 'PHARMACY'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Hospital Monte Azul'), 'HOSPITAL'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salud en Línea España'), 'ONLINE');


INSERT INTO organization.suppliers (name, supplier_code, country)
VALUES
    ('Novalune Therapeutics', 'SUP001', 'FR'),
    ('Rheinvale Biopharma', 'SUP002', 'DE');


-- S2 | Identity: fictional accounts only

INSERT INTO identity.users (last_name, first_name, email, password_hash, phone, role, status, creation_date, last_login, site_id, supplier_id)
VALUES
    ('Morel', 'Camille', 'camille.morel@solvana.example', '$2y$12$IskBfeUeQKhFlBfEbVc//.fI5lvGlcNgkzKbvBhdBfoa2LOfydDdy', NULL, 'ADMIN', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', NULL, NULL),
    ('Besson', 'Julien', 'julien.besson@solvana.example', '$2y$12$AxG9MvmvTULPu/ggDMUxaeDmbn/w3w2FStyf4rn46kkwyU6X2Fi5K', NULL, 'REGIONAL_PLANNER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), NULL),
    ('Vogt', 'Lena', 'lena.vogt@solvana.example', '$2y$12$9cIWkS.W2YP5bzEFN/Tm7.VmHJp6mMrJ56ZDRFXgsn1yXuSaPXd.S', NULL, 'REGIONAL_PLANNER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), NULL),
    ('Keane', 'Niamh', 'niamh.keane@solvana.example', '$2y$12$jKZvdCnVPRbkBcNr7eetcOcgHYE/DqS8zG.6yTjnER2L2NXa48PLC', NULL, 'REGIONAL_PLANNER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), NULL),
    ('Rinaldi', 'Matteo', 'matteo.rinaldi@solvana.example', '$2y$12$Fpf7sBst.7AHXp7CLry/F.uOuz.w5R6REwRBsXAhaReklkIYRm26C', NULL, 'REGIONAL_PLANNER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), NULL),
    ('Serrano', 'Lucía', 'lucia.serrano@solvana.example', '$2y$12$UDwqpNFBGXJVaPpaJk1TmuKrIpE9i8hVDvttDhJISeqXWJ1Jq.pl.', NULL, 'REGIONAL_PLANNER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), NULL),
    ('Dumont', 'Claire', 'claire.dumont@solvana.example', '$2y$12$6SPOGRL4lk0W1JmIHt4QD.TR.fOPcpdc73si.cphntv/dgWWPox4S', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), NULL),
    ('Marchal', 'Antoine', 'antoine.marchal@solvana.example', '$2y$12$BB1n2h2QHLQfOFc4ajacKOrEF9dOa7bUtR14QQ8q6yYQZ9hck0Dfy', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri'), NULL),
    ('Roux', 'Sophie', 'sophie.roux@solvana.example', '$2y$12$bdWdEnMmaafPiZI3/x0lR.nVAUJrT8FTKMi8QSTqkEU4DASmNpE5u', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes'), NULL),
    ('Garnier', 'Nicolas', 'nicolas.garnier@solvana.example', '$2y$12$1.rhSwjCPwEaMMxIUmCKd.NMgzcWsXn2aYhxfqp/1exBAPCGQwyHy', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives'), NULL),
    ('Fabre', 'Manon', 'manon.fabre@solvana.example', '$2y$12$A99p2/vsf5cZAN0pgi6F7ebfFAe3cx8bGFC6APnO8EhYBtYIU2Jie', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France'), NULL),
    ('Keller', 'Anna', 'anna.keller@solvana.example', '$2y$12$9vSP0L7wmSxd1s8dBRYQxOJ3bKh7zp/o1BqbjimHfyPo7QbZqpaLO', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain'), NULL),
    ('Richter', 'Jonas', 'jonas.richter@solvana.example', '$2y$12$iicvIgrdcU.NnBaNyhqrkeg3LPCQIffitL4M68fEwq/3uaK4YOVuO', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld'), NULL),
    ('Neumann', 'Mara', 'mara.neumann@solvana.example', '$2y$12$nI/ynnZLX5jg76q7xJX5GeA6ia93vzP6d3sDTKVwyxWrDHs5evgWK', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern'), NULL),
    ('Hartmann', 'Felix', 'felix.hartmann@solvana.example', '$2y$12$aQAsZ4hze54FWminZR9k3eESkqdsiVKfGKzJAGkITSu.3V4cMXHby', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain'), NULL),
    ('Schuster', 'Lea', 'lea.schuster@solvana.example', '$2y$12$6/4F0bAkK6PP7eoAXSbqY.vv4rD605OxPAArOtw86aa8oMFZmUpNe', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Solvana Gesundheitsversand'), NULL),
    ('Brennan', 'Aoife', 'aoife.brennan@solvana.example', '$2y$12$h6bRhInUzVE.IlIFbYDwIOI3YOZWqOJgplWH3tY9DUjN1ojVhi.L6', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), NULL),
    ('Doyle', 'Cian', 'cian.doyle@solvana.example', '$2y$12$2cBrXV53koG1BuZkIDTGtO/eeaw22jnHr5DEafMYNSBLInYRqm3xe', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy'), NULL),
    ('Byrne', 'Orla', 'orla.byrne@solvana.example', '$2y$12$edCgHudYuuCKqbl3dnFIf.mBmsy/uCAr0sdh0Yj7yjU/0QUjvHYgq', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy'), NULL),
    ('Gallagher', 'Eoin', 'eoin.gallagher@solvana.example', '$2y$12$reaE0AluthTSt8TomFQdW..J3PZYwTgogVyGEexyOBMsHtP8zQxxm', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Oakridge Medical Centre'), NULL),
    ('Nolan', 'Maeve', 'maeve.nolan@solvana.example', '$2y$12$..nXjDSfPYLfR/zJDFZpLeB2QWHJBW0LrlWZAVbtxQQI1Lq4bQsci', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Solvana Health Direct Ireland'), NULL),
    ('Ferraro', 'Giulia', 'giulia.ferraro@solvana.example', '$2y$12$.eNd7QaCqTYg1JJ/HSohLejSHlTz/FEuqycf14xNa2rGSSCHmNtVm', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), NULL),
    ('Moretti', 'Luca', 'luca.moretti@solvana.example', '$2y$12$4Eom47fUjsRUwG.NOB3m3uwpj9.5F7uwGseE/pv2M/LVSW.JLAavm', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Serena'), NULL),
    ('Conti', 'Chiara', 'chiara.conti@solvana.example', '$2y$12$DNHBt6QiqqJtCMSRSQCY/.vctsyEhLVScVwrSUPCb/rMUcXcgSJQC', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia del Borgo Verde'), NULL),
    ('Marini', 'Alessandro', 'alessandro.marini@solvana.example', '$2y$12$wU9.J/LxZ24d/1F0YUqETezuQFq54qmGK5ymFD7LcuNEjxojbkmCi', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Ospedale Aurora delle Colline'), NULL),
    ('Ricci', 'Elena', 'elena.ricci@solvana.example', '$2y$12$vl5S6Witz9mfOoCubSy9fuOtJ6eEg9pEsvpblRzocRJzpoU/w3iaW', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Solvana Salute Online Italia'), NULL),
    ('Vidal', 'María', 'maria.vidal@solvana.example', '$2y$12$VVl15Hnmp7N4XvxiUFNL/.BTo229NuPm17wDexRc1K3nfrrn/pYBO', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), NULL),
    ('Navarro', 'Diego', 'diego.navarro@solvana.example', '$2y$12$xCX1Yn53XrYQJuk9xcT.X.UkSjbRAKpUZ8O6O6mLBU/6.ic8/uCaG', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Brisa del Mar'), NULL),
    ('Soler', 'Carmen', 'carmen.soler@solvana.example', '$2y$12$uzbNAoh89QIMKdXz1vM4D.PVAXmxdNlcKN0A8e3o3FbOaVRrmnXN2', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Sendero Verde'), NULL),
    ('Molina', 'Álvaro', 'alvaro.molina@solvana.example', '$2y$12$5jS.R5MO4mbmgjI0jLRVHOjD3SJ9Ml1pb2yXRWAZdadlFdHKACBhy', NULL, 'PHARMACIST', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', (SELECT site_id FROM organization.sites WHERE name = 'Hospital Monte Azul'), NULL),
    ('Romero', 'Isabel', 'isabel.romero@solvana.example', '$2y$12$sgc9J6ME59uq3MzE4RyHO.ZtmH9j4utzC4xokm9yAstbP6ePnjYpa', NULL, 'PHARMACIST', 'INACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', NULL, (SELECT site_id FROM organization.sites WHERE name = 'Solvana Salud en Línea España'), NULL),
    ('Carpentier', 'Élise', 'elise.carpentier@solvana.example', '$2y$12$LWDYKSPeREL8ZWkQ2q3Pa.iGp3XyHZ.zijh9da8xBqR.tVhD7nFui', NULL, 'QUALITY', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', NULL, NULL),
    ('Leroux', 'Thomas', 'thomas.leroux@solvana.example', '$2y$12$wyIcJ/FY0/UdhSrNGOGYKu7xKEZfLpZR4pPouXFUelnTs9ExHzAii', NULL, 'SUPPLIER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', NULL, (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ('Weber', 'Hannah', 'hannah.weber@solvana.example', '$2y$12$ykYheBuqJXUJdYXVErOtLOYDqqgzJZY8j8ksc.pzkxtaQtsAQjKVm', NULL, 'SUPPLIER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', NULL, (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP002')),
    ('Reed', 'Oliver', 'oliver.reed@solvana.example', '$2y$12$PAWEyAFkna5GNSCcea..gel2MczGB6nAhY1YWVX/I6rUn6843z5Uu', NULL, 'PARTNER', 'ACTIVE', CURRENT_TIMESTAMP - INTERVAL '720 hours', CURRENT_TIMESTAMP - INTERVAL '24 hours', NULL, NULL),
    ('Perrin', 'Sarah', 'sarah.perrin@solvana.example', '$2y$12$snw4rbjguUDICrRgtHbZHezIKh6QKkjlEM3wdcYlKK.WBnZFEgHpe', NULL, 'PHARMACIST', 'PENDING', CURRENT_TIMESTAMP - INTERVAL '720 hours', NULL, (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), NULL);


-- S3 | Catalog: invented product references and batch numbers

INSERT INTO catalog.products (name, cip_code, temperature_sensitive)
VALUES
    ('Paracetamol 500 mg - 16 tablets', 'SP-CIP-0001', FALSE),
    ('Ibuprofen 200 mg - 20 tablets', 'SP-CIP-0002', FALSE),
    ('Insulin glargine 100 IU/mL - 5 pens', 'SP-CIP-0003', TRUE),
    ('Amoxicillin 500 mg - 12 capsules', 'SP-CIP-0004', FALSE),
    ('Cetirizine 10 mg - 30 tablets', 'SP-CIP-0005', FALSE),
    ('Influenza vaccine - 0.5 mL dose', 'SP-CIP-0006', TRUE),
    ('Omeprazole 20 mg - 28 capsules', 'SP-CIP-0007', FALSE),
    ('Metformin 500 mg - 60 tablets', 'SP-CIP-0008', FALSE),
    ('Adalimumab 40 mg - 2 prefilled pens', 'SP-CIP-0009', TRUE),
    ('Salbutamol 100 mcg - 200 doses', 'SP-CIP-0010', FALSE),
    ('Amlodipine 5 mg - 30 tablets', 'SP-CIP-0011', FALSE),
    ('Oral rehydration salts - 10 sachets', 'SP-CIP-0012', FALSE);


INSERT INTO catalog.batches (product_id, batch_number, expiry_date, status)
VALUES
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0001'), 'LOT-01-1', CURRENT_DATE + 14, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0001'), 'LOT-01-2', CURRENT_DATE + 182, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0001'), 'LOT-01-3', CURRENT_DATE + 240, 'RECALLED'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0002'), 'LOT-02-1', CURRENT_DATE + 86, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0002'), 'LOT-02-2', CURRENT_DATE + 184, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0002'), 'LOT-02-3', CURRENT_DATE - 10, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0003'), 'LOT-03-1', CURRENT_DATE + 89, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0003'), 'LOT-03-2', CURRENT_DATE + 186, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0003'), 'LOT-03-3', CURRENT_DATE + 240, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0004'), 'LOT-04-1', CURRENT_DATE + 10, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0004'), 'LOT-04-2', CURRENT_DATE + 188, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0004'), 'LOT-04-3', CURRENT_DATE + 240, 'RECALLED'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0005'), 'LOT-05-1', CURRENT_DATE + 95, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0005'), 'LOT-05-2', CURRENT_DATE + 190, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0005'), 'LOT-05-3', CURRENT_DATE - 10, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0006'), 'LOT-06-1', CURRENT_DATE + 98, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0006'), 'LOT-06-2', CURRENT_DATE + 192, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0006'), 'LOT-06-3', CURRENT_DATE + 240, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0007'), 'LOT-07-1', CURRENT_DATE + 22, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0007'), 'LOT-07-2', CURRENT_DATE + 194, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0007'), 'LOT-07-3', CURRENT_DATE + 240, 'QUARANTINED'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0008'), 'LOT-08-1', CURRENT_DATE + 104, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0008'), 'LOT-08-2', CURRENT_DATE + 196, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0008'), 'LOT-08-3', CURRENT_DATE - 10, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0009'), 'LOT-09-1', CURRENT_DATE + 107, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0009'), 'LOT-09-2', CURRENT_DATE + 198, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0009'), 'LOT-09-3', CURRENT_DATE + 240, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0010'), 'LOT-10-1', CURRENT_DATE + 18, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0010'), 'LOT-10-2', CURRENT_DATE + 200, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0010'), 'LOT-10-3', CURRENT_DATE + 240, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0011'), 'LOT-11-1', CURRENT_DATE + 113, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0011'), 'LOT-11-2', CURRENT_DATE + 202, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0011'), 'LOT-11-3', CURRENT_DATE + 240, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0012'), 'LOT-12-1', CURRENT_DATE + 116, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0012'), 'LOT-12-2', CURRENT_DATE + 204, 'AVAILABLE'),
    ((SELECT product_id FROM catalog.products WHERE cip_code = 'SP-CIP-0012'), 'LOT-12-3', CURRENT_DATE + 240, 'AVAILABLE');


-- S4 | Inventory: snapshot, not historical movements

INSERT INTO inventory.stocks (site_id, batch_id, quantity, threshold, last_update)
VALUES
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1'), 210, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-2'), 210, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 210, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1'), 220, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-2'), 220, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 220, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1'), 230, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-2'), 230, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-3'), 230, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1'), 240, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-2'), 240, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 240, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1'), 250, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-2'), 250, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 250, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1'), 260, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-2'), 260, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-3'), 260, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1'), 270, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-2'), 270, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 270, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1'), 280, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-2'), 280, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 280, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1'), 290, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-2'), 290, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-3'), 290, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 300, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-2'), 300, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-3'), 300, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1'), 310, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 310, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-3'), 310, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1'), 320, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-2'), 320, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-3'), 320, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1'), 210, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-2'), 210, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 0, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1'), 220, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-2'), 220, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 220, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1'), 240, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-2'), 240, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 0, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1'), 250, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-2'), 250, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 250, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1'), 270, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-2'), 270, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 270, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1'), 280, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-2'), 280, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 280, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 300, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-2'), 300, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-3'), 300, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1'), 310, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 310, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-3'), 310, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1'), 320, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-2'), 320, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-3'), 320, 30, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1'), 40, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 45, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 50, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1'), 38, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1'), 43, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 48, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 4, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1'), 41, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1'), 46, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 5, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 56, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1'), 44, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1'), 6, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 54, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 59, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1'), 7, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1'), 52, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 57, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 62, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1'), 50, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 55, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 60, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 8, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1'), 53, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1'), 58, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 3, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 68, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1'), 56, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1'), 4, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 66, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 71, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1'), 5, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1'), 64, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 69, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Gesundheitsversand'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 62, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Gesundheitsversand'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1'), 67, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Gesundheitsversand'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Gesundheitsversand'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 6, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1'), 65, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 7, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 80, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1'), 8, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 78, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 83, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1'), 3, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1'), 76, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 81, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 86, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Oakridge Medical Centre'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1'), 74, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Oakridge Medical Centre'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1'), 79, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Oakridge Medical Centre'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 84, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Oakridge Medical Centre'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 4, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Health Direct Ireland'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1'), 77, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Health Direct Ireland'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1'), 82, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Health Direct Ireland'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 5, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Health Direct Ireland'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 92, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1'), 80, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1'), 6, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 90, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 95, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Serena'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1'), 7, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Serena'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1'), 88, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Serena'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 93, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Serena'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 98, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia del Borgo Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1'), 86, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia del Borgo Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 91, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia del Borgo Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 96, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia del Borgo Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 8, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Ospedale Aurora delle Colline'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1'), 89, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Ospedale Aurora delle Colline'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1'), 94, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Ospedale Aurora delle Colline'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 3, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Ospedale Aurora delle Colline'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 104, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salute Online Italia'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1'), 92, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salute Online Italia'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1'), 4, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salute Online Italia'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 102, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salute Online Italia'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1'), 5, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1'), 100, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 110, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Brisa del Mar'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 98, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Brisa del Mar'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Brisa del Mar'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3'), 108, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Brisa del Mar'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 6, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Sendero Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Sendero Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1'), 106, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Sendero Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1'), 7, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Farmacia Sendero Verde'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), 36, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Hospital Monte Azul'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1'), 104, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Hospital Monte Azul'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1'), 8, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Hospital Monte Azul'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-2'), 114, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Hospital Monte Azul'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3'), 39, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salud en Línea España'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salud en Línea España'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salud en Línea España'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours'),
    ((SELECT site_id FROM organization.sites WHERE name = 'Solvana Salud en Línea España'), (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-3'), 0, 10, CURRENT_TIMESTAMP - INTERVAL '48 hours');


-- S5 | Logistics: one shipment per order, two candidate modes per shipment

INSERT INTO logistics.transport_modes (type, cold_chain)
VALUES
    ('STANDARD_TRUCK', FALSE),
    ('REFRIGERATED_TRUCK', TRUE),
    ('AIR_FREIGHT', TRUE),
    ('SPECIALIZED_COURIER', FALSE);


INSERT INTO logistics.orders (order_number, order_date, type, status)
VALUES
    ('ORD-001', CURRENT_DATE - 1, 'STANDARD', 'PENDING'),
    ('ORD-002', CURRENT_DATE - 5, 'REPLENISHMENT', 'CONFIRMED'),
    ('ORD-003', CURRENT_DATE - 5, 'EMERGENCY', 'COMPLETED'),
    ('ORD-004', CURRENT_DATE - 7, 'STANDARD', 'CANCELLED'),
    ('ORD-005', CURRENT_DATE - 1, 'REPLENISHMENT', 'PENDING'),
    ('ORD-006', CURRENT_DATE - 5, 'EMERGENCY', 'CONFIRMED'),
    ('ORD-007', CURRENT_DATE - 5, 'STANDARD', 'COMPLETED'),
    ('ORD-008', CURRENT_DATE - 7, 'REPLENISHMENT', 'CANCELLED'),
    ('ORD-009', CURRENT_DATE - 1, 'EMERGENCY', 'PENDING'),
    ('ORD-010', CURRENT_DATE - 5, 'STANDARD', 'CONFIRMED'),
    ('ORD-011', CURRENT_DATE - 5, 'REPLENISHMENT', 'COMPLETED'),
    ('ORD-012', CURRENT_DATE - 7, 'EMERGENCY', 'CANCELLED'),
    ('ORD-013', CURRENT_DATE - 1, 'STANDARD', 'PENDING'),
    ('ORD-014', CURRENT_DATE - 5, 'REPLENISHMENT', 'CONFIRMED'),
    ('ORD-015', CURRENT_DATE - 5, 'EMERGENCY', 'COMPLETED'),
    ('ORD-016', CURRENT_DATE - 7, 'STANDARD', 'CANCELLED'),
    ('ORD-017', CURRENT_DATE - 1, 'REPLENISHMENT', 'PENDING'),
    ('ORD-018', CURRENT_DATE - 5, 'EMERGENCY', 'CONFIRMED'),
    ('ORD-019', CURRENT_DATE - 5, 'STANDARD', 'COMPLETED'),
    ('ORD-020', CURRENT_DATE - 7, 'REPLENISHMENT', 'CANCELLED'),
    ('ORD-021', CURRENT_DATE - 1, 'EMERGENCY', 'PENDING'),
    ('ORD-022', CURRENT_DATE - 5, 'STANDARD', 'CONFIRMED'),
    ('ORD-023', CURRENT_DATE - 5, 'REPLENISHMENT', 'COMPLETED'),
    ('ORD-024', CURRENT_DATE - 7, 'EMERGENCY', 'CANCELLED');


INSERT INTO logistics.order_suppliers (order_id, supplier_id)
VALUES
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-001'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-002'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-003'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-004'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-005'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-006'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-007'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP002')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-008'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP002')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-009'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-010'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP002')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-011'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-012'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-013'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-014'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-015'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-016'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP002')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-017'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-018'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-019'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP002')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-020'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP002')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-021'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-022'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-023'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001')),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-024'), (SELECT supplier_id FROM organization.suppliers WHERE supplier_code = 'SUP001'));


INSERT INTO logistics.order_stocks (order_id, stock_id, quantity)
VALUES
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-001'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1')), 11),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-001'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1')), 12),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-002'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1')), 12),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-002'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1')), 13),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-003'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1')), 13),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-003'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1')), 14),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-004'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1')), 14),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-004'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1')), 15),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-005'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1')), 15),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-005'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1')), 16),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-006'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1')), 16),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-006'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), 17),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-007'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1')), 17),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-007'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1')), 18),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-008'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1')), 18),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-008'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1')), 19),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-009'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1')), 19),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-009'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1')), 10),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-010'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), 10),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-010'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1')), 11),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-011'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1')), 11),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-011'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1')), 12),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-012'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1')), 12),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-012'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1')), 13),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-013'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1')), 13),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-013'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1')), 14),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-014'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1')), 14),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-014'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1')), 15),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-015'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1')), 15),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-015'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1')), 16),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-016'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1')), 16),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-016'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1')), 17),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-017'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1')), 17),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-017'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1')), 18),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-018'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-06-1')), 18),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-018'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), 19),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-019'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1')), 19),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-019'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1')), 10),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-020'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1')), 10),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-020'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Frankfurt') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1')), 11),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-021'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1')), 11),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-021'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1')), 12),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-022'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), 12),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-022'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-1')), 13),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-023'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-11-1')), 13),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-023'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1')), 14),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-024'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1')), 14),
    ((SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-024'), (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Logistics Lyon') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1')), 15);


INSERT INTO logistics.shipments (shipment_number, order_id, destination_site_id, transport_mode_id, shipment_date, estimated_arrival, status, cost)
VALUES
    ('SHP-001', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-001'), (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), CURRENT_DATE + 1, CURRENT_TIMESTAMP + INTERVAL '36 hours', 'PLANNED', 94),
    ('SHP-002', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-002'), (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), CURRENT_DATE - 3, CURRENT_TIMESTAMP + INTERVAL '24 hours', 'IN_TRANSIT', 190),
    ('SHP-003', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-003'), (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '24 hours', 'DELIVERED', 195),
    ('SHP-004', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-004'), (SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 5, CURRENT_TIMESTAMP - INTERVAL '72 hours', 'CANCELLED', 106),
    ('SHP-005', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-005'), (SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE + 1, CURRENT_TIMESTAMP + INTERVAL '36 hours', 'PLANNED', 205),
    ('SHP-006', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-006'), (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '2 hours', 'IN_TRANSIT', 210),
    ('SHP-007', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-007'), (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '24 hours', 'DELIVERED', 118),
    ('SHP-008', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-008'), (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 5, CURRENT_TIMESTAMP - INTERVAL '72 hours', 'CANCELLED', 122),
    ('SHP-009', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-009'), (SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE + 1, CURRENT_TIMESTAMP + INTERVAL '36 hours', 'PLANNED', 225),
    ('SHP-010', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-010'), (SELECT site_id FROM organization.sites WHERE name = 'Solvana Gesundheitsversand'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 3, CURRENT_TIMESTAMP + INTERVAL '24 hours', 'IN_TRANSIT', 130),
    ('SHP-011', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-011'), (SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '24 hours', 'DELIVERED', 235),
    ('SHP-012', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-012'), (SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 5, CURRENT_TIMESTAMP - INTERVAL '72 hours', 'CANCELLED', 138),
    ('SHP-013', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-013'), (SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), CURRENT_DATE + 1, CURRENT_TIMESTAMP + INTERVAL '36 hours', 'PLANNED', 142),
    ('SHP-014', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-014'), (SELECT site_id FROM organization.sites WHERE name = 'Oakridge Medical Centre'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), CURRENT_DATE - 3, CURRENT_TIMESTAMP + INTERVAL '24 hours', 'IN_TRANSIT', 250),
    ('SHP-015', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-015'), (SELECT site_id FROM organization.sites WHERE name = 'Solvana Health Direct Ireland'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '24 hours', 'DELIVERED', 255),
    ('SHP-016', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-016'), (SELECT site_id FROM organization.sites WHERE name = 'Farmacia dei Gelsi'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 5, CURRENT_TIMESTAMP - INTERVAL '72 hours', 'CANCELLED', 154),
    ('SHP-017', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-017'), (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Serena'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE + 1, CURRENT_TIMESTAMP + INTERVAL '36 hours', 'PLANNED', 265),
    ('SHP-018', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-018'), (SELECT site_id FROM organization.sites WHERE name = 'Farmacia del Borgo Verde'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '2 hours', 'IN_TRANSIT', 270),
    ('SHP-019', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-019'), (SELECT site_id FROM organization.sites WHERE name = 'Ospedale Aurora delle Colline'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '24 hours', 'DELIVERED', 166),
    ('SHP-020', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-020'), (SELECT site_id FROM organization.sites WHERE name = 'Solvana Salute Online Italia'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 5, CURRENT_TIMESTAMP - INTERVAL '72 hours', 'CANCELLED', 170),
    ('SHP-021', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-021'), (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Valle Claro'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE + 1, CURRENT_TIMESTAMP + INTERVAL '36 hours', 'PLANNED', 285),
    ('SHP-022', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-022'), (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Brisa del Mar'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 3, CURRENT_TIMESTAMP + INTERVAL '24 hours', 'IN_TRANSIT', 178),
    ('SHP-023', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-023'), (SELECT site_id FROM organization.sites WHERE name = 'Farmacia Sendero Verde'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '24 hours', 'DELIVERED', 295),
    ('SHP-024', (SELECT order_id FROM logistics.orders WHERE order_number = 'ORD-024'), (SELECT site_id FROM organization.sites WHERE name = 'Hospital Monte Azul'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), CURRENT_DATE - 5, CURRENT_TIMESTAMP - INTERVAL '72 hours', 'CANCELLED', 186);


INSERT INTO logistics.recommendations (shipment_id, transport_mode_id, reviewed_by, estimated_cost, estimated_delay, cold_chain_ok, status)
VALUES
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-001'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 94, 240, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-001'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 154, 120, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-002'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), 190, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-002'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), 250, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-003'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), 195, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-003'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), 155, 120, FALSE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-004'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 106, 240, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-004'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 66, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-005'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), NULL, 205, 180, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-005'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), NULL, 265, 120, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-006'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), 210, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-006'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), 170, 120, FALSE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-007'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), 118, 240, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-007'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), 178, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-008'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 122, 240, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-008'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 82, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-009'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), NULL, 225, 180, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-009'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 185, 120, FALSE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-010'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), 130, 240, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-010'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), 90, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-011'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), 235, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-011'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), 295, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-012'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 138, 240, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-012'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 98, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-013'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 142, 240, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-013'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 202, 120, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-014'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), 250, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-014'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), 310, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-015'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), 255, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-015'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), 215, 120, FALSE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-016'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 154, 240, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-016'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 114, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-017'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), NULL, 265, 180, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-017'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), NULL, 325, 120, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-018'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), 270, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-018'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), 230, 120, FALSE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-019'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), 166, 240, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-019'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), 226, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-020'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 170, 240, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-020'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 130, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-021'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), NULL, 285, 180, TRUE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-021'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 245, 120, FALSE, 'PENDING'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-022'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), 178, 240, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-022'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), 138, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-023'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'REFRIGERATED_TRUCK'), (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), 295, 180, TRUE, 'ACCEPTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-023'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'AIR_FREIGHT'), (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), 355, 120, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-024'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'SPECIALIZED_COURIER'), NULL, 186, 240, TRUE, 'REJECTED'),
    ((SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-024'), (SELECT transport_mode_id FROM logistics.transport_modes WHERE type = 'STANDARD_TRUCK'), NULL, 146, 120, TRUE, 'REJECTED');


-- S6 | Quality: two recalled batches, one quarantined batch

INSERT INTO quality.recalls (batch_id, triggered_by, recall_date, reason, status)
VALUES
    ((SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'elise.carpentier@solvana.example'), CURRENT_TIMESTAMP - INTERVAL '72 hours', 'R01 - Primary packaging seal defect', 'ACTIVE'),
    ((SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'elise.carpentier@solvana.example'), CURRENT_TIMESTAMP - INTERVAL '144 hours', 'R02 - Incorrect strength on outer label', 'IN_PROGRESS');


-- S7 | Monitoring: alert sources and recipients consistent with V9

INSERT INTO monitoring.alerts (type, alert_date, message, status, stock_id, shipment_id, recall_id)
VALUES
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L01: Stock below threshold at Pharmacie des Tilleuls LOT-01-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Tilleuls') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L02: Stock below threshold at Centre Hospitalier des Rives LOT-08-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L03: Stock below threshold at Solvana Santé en Ligne France LOT-05-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Solvana Santé en Ligne France') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L04: Stock below threshold at Apotheke Sonnenfeld LOT-10-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L05: Stock below threshold at Apotheke Morgenstern LOT-12-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Morgenstern') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L06: Stock below threshold at Klinikum Silberhain LOT-09-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Klinikum Silberhain') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-09-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L07: Stock below threshold at Willowmere Pharmacy LOT-03-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Willowmere Pharmacy') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-03-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-L08: Stock below threshold at Cedarbrook Pharmacy LOT-12-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-12-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '20 hours', 'ALT-L09: Stock below threshold at Cedarbrook Pharmacy LOT-04-1', 'ACKNOWLEDGED', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Cedarbrook Pharmacy') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1')), NULL, NULL),
    ('LOW_STOCK', CURRENT_TIMESTAMP - INTERVAL '20 hours', 'ALT-L10: Stock below threshold at Silverfern Pharmacy LOT-01-1', 'ACKNOWLEDGED', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Silverfern Pharmacy') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-01-1')), NULL, NULL),
    ('EXPIRING_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-E01: Batch nearing expiry at Pharmacie des Cimes LOT-07-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1')), NULL, NULL),
    ('EXPIRING_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-E02: Batch nearing expiry at Centre Hospitalier des Rives LOT-04-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-04-1')), NULL, NULL),
    ('EXPIRING_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-E03: Batch nearing expiry at Centre Hospitalier des Rives LOT-10-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Centre Hospitalier des Rives') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), NULL, NULL),
    ('EXPIRING_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-E04: Batch nearing expiry at Apotheke Lindenhain LOT-10-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Lindenhain') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), NULL, NULL),
    ('EXPIRING_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-E05: Batch nearing expiry at Apotheke Sonnenfeld LOT-07-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-07-1')), NULL, NULL),
    ('EXPIRING_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-E06: Batch nearing expiry at Apotheke Sonnenfeld LOT-10-1', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Apotheke Sonnenfeld') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-10-1')), NULL, NULL),
    ('EXPIRED_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-X01: Expired batch at Pharmacie du Val Fleuri LOT-05-3', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie du Val Fleuri') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-05-3')), NULL, NULL),
    ('EXPIRED_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-X02: Expired batch at Pharmacie des Cimes LOT-02-3', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-02-3')), NULL, NULL),
    ('EXPIRED_BATCH', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-X03: Expired batch at Pharmacie des Cimes LOT-08-3', 'OPEN', (SELECT stock_id FROM inventory.stocks WHERE site_id = (SELECT site_id FROM organization.sites WHERE name = 'Pharmacie des Cimes') AND batch_id = (SELECT batch_id FROM catalog.batches WHERE batch_number = 'LOT-08-3')), NULL, NULL),
    ('RECALL', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-R01: Network recall for batch LOT-01-3', 'OPEN', NULL, NULL, (SELECT recall_id FROM quality.recalls WHERE reason = 'R01 - Primary packaging seal defect')),
    ('RECALL', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-R02: Network recall for batch LOT-04-3', 'OPEN', NULL, NULL, (SELECT recall_id FROM quality.recalls WHERE reason = 'R02 - Incorrect strength on outer label')),
    ('SHIPMENT_DELAY', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-D06: Delivery overdue: SHP-006', 'OPEN', NULL, (SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-006'), NULL),
    ('SHIPMENT_DELAY', CURRENT_TIMESTAMP - INTERVAL '1 hours', 'ALT-D18: Delivery overdue: SHP-018', 'OPEN', NULL, (SELECT shipment_id FROM logistics.shipments WHERE shipment_number = 'SHP-018'), NULL);


INSERT INTO monitoring.alert_users (alert_id, user_id)
VALUES
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L01: Stock below threshold at Pharmacie des Tilleuls LOT-01-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L01: Stock below threshold at Pharmacie des Tilleuls LOT-01-1'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L01: Stock below threshold at Pharmacie des Tilleuls LOT-01-1'), (SELECT user_id FROM identity.users WHERE email = 'claire.dumont@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L02: Stock below threshold at Centre Hospitalier des Rives LOT-08-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L02: Stock below threshold at Centre Hospitalier des Rives LOT-08-1'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L02: Stock below threshold at Centre Hospitalier des Rives LOT-08-1'), (SELECT user_id FROM identity.users WHERE email = 'nicolas.garnier@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L03: Stock below threshold at Solvana Santé en Ligne France LOT-05-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L03: Stock below threshold at Solvana Santé en Ligne France LOT-05-1'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L03: Stock below threshold at Solvana Santé en Ligne France LOT-05-1'), (SELECT user_id FROM identity.users WHERE email = 'manon.fabre@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L04: Stock below threshold at Apotheke Sonnenfeld LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L04: Stock below threshold at Apotheke Sonnenfeld LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L04: Stock below threshold at Apotheke Sonnenfeld LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'jonas.richter@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L05: Stock below threshold at Apotheke Morgenstern LOT-12-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L05: Stock below threshold at Apotheke Morgenstern LOT-12-1'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L05: Stock below threshold at Apotheke Morgenstern LOT-12-1'), (SELECT user_id FROM identity.users WHERE email = 'mara.neumann@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L06: Stock below threshold at Klinikum Silberhain LOT-09-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L06: Stock below threshold at Klinikum Silberhain LOT-09-1'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L06: Stock below threshold at Klinikum Silberhain LOT-09-1'), (SELECT user_id FROM identity.users WHERE email = 'felix.hartmann@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L07: Stock below threshold at Willowmere Pharmacy LOT-03-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L07: Stock below threshold at Willowmere Pharmacy LOT-03-1'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L07: Stock below threshold at Willowmere Pharmacy LOT-03-1'), (SELECT user_id FROM identity.users WHERE email = 'aoife.brennan@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L08: Stock below threshold at Cedarbrook Pharmacy LOT-12-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L08: Stock below threshold at Cedarbrook Pharmacy LOT-12-1'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L08: Stock below threshold at Cedarbrook Pharmacy LOT-12-1'), (SELECT user_id FROM identity.users WHERE email = 'cian.doyle@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L09: Stock below threshold at Cedarbrook Pharmacy LOT-04-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L09: Stock below threshold at Cedarbrook Pharmacy LOT-04-1'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L09: Stock below threshold at Cedarbrook Pharmacy LOT-04-1'), (SELECT user_id FROM identity.users WHERE email = 'cian.doyle@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L10: Stock below threshold at Silverfern Pharmacy LOT-01-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L10: Stock below threshold at Silverfern Pharmacy LOT-01-1'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-L10: Stock below threshold at Silverfern Pharmacy LOT-01-1'), (SELECT user_id FROM identity.users WHERE email = 'orla.byrne@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E01: Batch nearing expiry at Pharmacie des Cimes LOT-07-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E01: Batch nearing expiry at Pharmacie des Cimes LOT-07-1'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E01: Batch nearing expiry at Pharmacie des Cimes LOT-07-1'), (SELECT user_id FROM identity.users WHERE email = 'sophie.roux@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E02: Batch nearing expiry at Centre Hospitalier des Rives LOT-04-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E02: Batch nearing expiry at Centre Hospitalier des Rives LOT-04-1'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E02: Batch nearing expiry at Centre Hospitalier des Rives LOT-04-1'), (SELECT user_id FROM identity.users WHERE email = 'nicolas.garnier@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E03: Batch nearing expiry at Centre Hospitalier des Rives LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E03: Batch nearing expiry at Centre Hospitalier des Rives LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E03: Batch nearing expiry at Centre Hospitalier des Rives LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'nicolas.garnier@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E04: Batch nearing expiry at Apotheke Lindenhain LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E04: Batch nearing expiry at Apotheke Lindenhain LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E04: Batch nearing expiry at Apotheke Lindenhain LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'anna.keller@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E05: Batch nearing expiry at Apotheke Sonnenfeld LOT-07-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E05: Batch nearing expiry at Apotheke Sonnenfeld LOT-07-1'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E05: Batch nearing expiry at Apotheke Sonnenfeld LOT-07-1'), (SELECT user_id FROM identity.users WHERE email = 'jonas.richter@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E06: Batch nearing expiry at Apotheke Sonnenfeld LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E06: Batch nearing expiry at Apotheke Sonnenfeld LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-E06: Batch nearing expiry at Apotheke Sonnenfeld LOT-10-1'), (SELECT user_id FROM identity.users WHERE email = 'jonas.richter@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X01: Expired batch at Pharmacie du Val Fleuri LOT-05-3'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X01: Expired batch at Pharmacie du Val Fleuri LOT-05-3'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X01: Expired batch at Pharmacie du Val Fleuri LOT-05-3'), (SELECT user_id FROM identity.users WHERE email = 'antoine.marchal@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X02: Expired batch at Pharmacie des Cimes LOT-02-3'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X02: Expired batch at Pharmacie des Cimes LOT-02-3'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X02: Expired batch at Pharmacie des Cimes LOT-02-3'), (SELECT user_id FROM identity.users WHERE email = 'sophie.roux@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X03: Expired batch at Pharmacie des Cimes LOT-08-3'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X03: Expired batch at Pharmacie des Cimes LOT-08-3'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-X03: Expired batch at Pharmacie des Cimes LOT-08-3'), (SELECT user_id FROM identity.users WHERE email = 'sophie.roux@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'elise.carpentier@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'claire.dumont@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'anna.keller@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'felix.hartmann@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'eoin.gallagher@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'luca.moretti@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R01: Network recall for batch LOT-01-3'), (SELECT user_id FROM identity.users WHERE email = 'diego.navarro@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'elise.carpentier@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'antoine.marchal@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'jonas.richter@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'maeve.nolan@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'chiara.conti@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-R02: Network recall for batch LOT-04-3'), (SELECT user_id FROM identity.users WHERE email = 'carmen.soler@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-D06: Delivery overdue: SHP-006'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-D06: Delivery overdue: SHP-006'), (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-D06: Delivery overdue: SHP-006'), (SELECT user_id FROM identity.users WHERE email = 'anna.keller@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-D18: Delivery overdue: SHP-018'), (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-D18: Delivery overdue: SHP-018'), (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example')),
    ((SELECT alert_id FROM monitoring.alerts WHERE message = 'ALT-D18: Delivery overdue: SHP-018'), (SELECT user_id FROM identity.users WHERE email = 'chiara.conti@solvana.example'));


INSERT INTO monitoring.audit_logs (log_date, action, details, performed_by, target_user_id)
VALUES
    (CURRENT_TIMESTAMP - INTERVAL '12 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-001', (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-002', (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-002', (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-003', (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-003', (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '156 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-004', (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '12 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-005', (SELECT user_id FROM identity.users WHERE email = 'julien.besson@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-006', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-006', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-007', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-007', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '156 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-008', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '12 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-009', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-010', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-010', (SELECT user_id FROM identity.users WHERE email = 'lena.vogt@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-011', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-011', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '156 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-012', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '12 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-013', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-014', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-014', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-015', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-015', (SELECT user_id FROM identity.users WHERE email = 'niamh.keane@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '156 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-016', (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '12 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-017', (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-018', (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-018', (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-019', (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-019', (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '156 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-020', (SELECT user_id FROM identity.users WHERE email = 'matteo.rinaldi@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '12 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-021', (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-022', (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-022', (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '108 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-023', (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '84 hours', 'ACCEPT_RECOMMENDATION', 'Transport recommendation accepted for SHP-023', (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '156 hours', 'CREATE_SHIPMENT', 'Shipment record created: SHP-024', (SELECT user_id FROM identity.users WHERE email = 'lucia.serrano@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '72 hours', 'TRIGGER_RECALL', 'R01 - Primary packaging seal defect', (SELECT user_id FROM identity.users WHERE email = 'elise.carpentier@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '144 hours', 'TRIGGER_RECALL', 'R02 - Incorrect strength on outer label', (SELECT user_id FROM identity.users WHERE email = 'elise.carpentier@solvana.example'), NULL),
    (CURRENT_TIMESTAMP - INTERVAL '48 hours', 'DEACTIVATE_USER', 'Site manager account deactivated after site closure', (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example'), (SELECT user_id FROM identity.users WHERE email = 'isabel.romero@solvana.example')),
    (CURRENT_TIMESTAMP - INTERVAL '24 hours', 'CREATE_USER', 'New site manager account awaiting activation', (SELECT user_id FROM identity.users WHERE email = 'camille.morel@solvana.example'), (SELECT user_id FROM identity.users WHERE email = 'sarah.perrin@solvana.example'));


-- Validate all fixture row counts before committing.
DO $$
BEGIN

    IF (SELECT COUNT(*) FROM organization.sites) <> 27 THEN
        RAISE EXCEPTION 'Unexpected seed count in organization.sites';
    END IF;

    IF (SELECT COUNT(*) FROM organization.distribution_centers) <> 2 THEN
        RAISE EXCEPTION 'Unexpected seed count in organization.distribution_centers';
    END IF;

    IF (SELECT COUNT(*) FROM organization.clients) <> 25 THEN
        RAISE EXCEPTION 'Unexpected seed count in organization.clients';
    END IF;

    IF (SELECT COUNT(*) FROM organization.suppliers) <> 2 THEN
        RAISE EXCEPTION 'Unexpected seed count in organization.suppliers';
    END IF;

    IF (SELECT COUNT(*) FROM identity.users) <> 36 THEN
        RAISE EXCEPTION 'Unexpected seed count in identity.users';
    END IF;

    IF (SELECT COUNT(*) FROM catalog.products) <> 12 THEN
        RAISE EXCEPTION 'Unexpected seed count in catalog.products';
    END IF;

    IF (SELECT COUNT(*) FROM catalog.batches) <> 36 THEN
        RAISE EXCEPTION 'Unexpected seed count in catalog.batches';
    END IF;

    IF (SELECT COUNT(*) FROM inventory.stocks) <> 163 THEN
        RAISE EXCEPTION 'Unexpected seed count in inventory.stocks';
    END IF;

    IF (SELECT COUNT(*) FROM logistics.transport_modes) <> 4 THEN
        RAISE EXCEPTION 'Unexpected seed count in logistics.transport_modes';
    END IF;

    IF (SELECT COUNT(*) FROM logistics.orders) <> 24 THEN
        RAISE EXCEPTION 'Unexpected seed count in logistics.orders';
    END IF;

    IF (SELECT COUNT(*) FROM logistics.order_suppliers) <> 24 THEN
        RAISE EXCEPTION 'Unexpected seed count in logistics.order_suppliers';
    END IF;

    IF (SELECT COUNT(*) FROM logistics.order_stocks) <> 48 THEN
        RAISE EXCEPTION 'Unexpected seed count in logistics.order_stocks';
    END IF;

    IF (SELECT COUNT(*) FROM logistics.shipments) <> 24 THEN
        RAISE EXCEPTION 'Unexpected seed count in logistics.shipments';
    END IF;

    IF (SELECT COUNT(*) FROM logistics.recommendations) <> 48 THEN
        RAISE EXCEPTION 'Unexpected seed count in logistics.recommendations';
    END IF;

    IF (SELECT COUNT(*) FROM quality.recalls) <> 2 THEN
        RAISE EXCEPTION 'Unexpected seed count in quality.recalls';
    END IF;

    IF (SELECT COUNT(*) FROM monitoring.alerts) <> 23 THEN
        RAISE EXCEPTION 'Unexpected seed count in monitoring.alerts';
    END IF;

    IF (SELECT COUNT(*) FROM monitoring.alert_users) <> 88 THEN
        RAISE EXCEPTION 'Unexpected seed count in monitoring.alert_users';
    END IF;

    IF (SELECT COUNT(*) FROM monitoring.audit_logs) <> 40 THEN
        RAISE EXCEPTION 'Unexpected seed count in monitoring.audit_logs';
    END IF;

END;
$$;

COMMIT;


-- 001_seed
-- Sample data for the AUM CRM schema (development only)
-- Run after 000_init.sql

BEGIN;

-- Users
-- NOTE: these hashes are placeholders, not real bcrypt output. Generate real ones in your app.
INSERT INTO users (email, password_hash, role) VALUES
    ('admin@aum.test',  '$2b$12$placeholderplaceholderplaceholderplaceholderplaceholde', 'admin'),
    ('amina@aum.test',  '$2b$12$placeholderplaceholderplaceholderplaceholderplaceholde', 'member'),
    ('brian@aum.test',  '$2b$12$placeholderplaceholderplaceholderplaceholderplaceholde', 'member'),
    ('cynthia@aum.test','$2b$12$placeholderplaceholderplaceholderplaceholderplaceholde', 'member');

-- Leads
INSERT INTO leads (name, company, email, phone, source, stage, status, created_at) VALUES
    ('Grace Wanjiru',   'Savanna Foods',      'grace@savannafoods.test',  '+254700111001', 'WEBSITE',      'NEW',         'ACTIVE',   NOW() - INTERVAL '2 days'),
    ('Peter Otieno',    'Lakeside Logistics', 'peter@lakesidelog.test',   '+254700111002', 'REFERRALS',    'CONTACTED',   'ACTIVE',   NOW() - INTERVAL '5 days'),
    ('Fatuma Hassan',   'Coastline Travel',   'fatuma@coastline.test',    '+254700111003', 'SOCIAL MEDIA', 'QUALIFIED',   'ACTIVE',   NOW() - INTERVAL '9 days'),
    ('Daniel Kimani',   'Kimani & Sons',      'daniel@kimaniandsons.test','+254700111004', 'COLD CALL',    'UNQUALIFIED', 'INACTIVE', NOW() - INTERVAL '14 days'),
    ('Esther Achieng',  'Victoria Textiles',  'esther@victoriatex.test',  '+254700111005', 'EMAIL',        'CONTACTED',   'ACTIVE',   NOW() - INTERVAL '3 days'),
    ('Samuel Mutiso',   'Mutiso Hardware',    'samuel@mutisohw.test',     '+254700111006', 'WEBSITE',      'QUALIFIED',   'ACTIVE',   NOW() - INTERVAL '11 days'),
    ('Linda Chebet',    'Rift Valley Dairy',  'linda@rvdairy.test',       '+254700111007', 'REFERRALS',    'CLOSED',      'INACTIVE', NOW() - INTERVAL '30 days'),
    ('Joseph Ouma',     '',                   '',                         '',              'COLD CALL',    'NEW',         'ACTIVE',   NOW() - INTERVAL '1 day'),
    ('Mercy Njeri',     'Highland Tea Co.',   'mercy@highlandtea.test',   '+254700111009', 'SOCIAL MEDIA', 'NEW',         'ACTIVE',   NOW() - INTERVAL '6 hours');

-- Customers
INSERT INTO customers (name, company, email, phone, notes, created_at) VALUES
    ('Robert Mwangi',  'Mwangi Agro Supplies', 'robert@mwangiagro.test', '+254700222001', 'Prefers email. Pays on 30-day terms.',     NOW() - INTERVAL '120 days'),
    ('Joyce Atieno',   'Atieno Pharmacy',      'joyce@atienopharma.test','+254700222002', 'Repeat buyer. Key contact for renewals.',  NOW() - INTERVAL '90 days'),
    ('Kevin Barasa',   'Barasa Construction',  'kevin@barasabuild.test', '+254700222003', '',                                         NOW() - INTERVAL '60 days'),
    ('Naomi Wafula',   'Sunrise Academy',      'naomi@sunriseacad.test', '+254700222004', 'Invoices go to the bursar.',               NOW() - INTERVAL '45 days'),
    ('Hassan Abdi',    'Abdi Transporters',    'hassan@abditrans.test',  '+254700222005', 'Large fleet; interested in volume pricing.', NOW() - INTERVAL '20 days');

-- Deals (customers looked up by email so ids don't need to be hard-coded)
INSERT INTO deals (name, customer_id, amount, stage, expected_close, created_at) VALUES
    ('Annual supply contract',
        (SELECT id FROM customers WHERE email = 'robert@mwangiagro.test'),  480000.00, 'NEGOTIATION', CURRENT_DATE + 14, NOW() - INTERVAL '25 days'),
    ('Pharmacy software licence',
        (SELECT id FROM customers WHERE email = 'joyce@atienopharma.test'),  125000.00, 'WON',         CURRENT_DATE - 10, NOW() - INTERVAL '40 days'),
    ('Site office fit-out',
        (SELECT id FROM customers WHERE email = 'kevin@barasabuild.test'),   310500.50, 'PROPOSAL',    CURRENT_DATE + 30, NOW() - INTERVAL '12 days'),
    ('School management system',
        (SELECT id FROM customers WHERE email = 'naomi@sunriseacad.test'),    89900.00, 'QUALIFIED',   CURRENT_DATE + 45, NOW() - INTERVAL '8 days'),
    ('Fleet tracking rollout',
        (SELECT id FROM customers WHERE email = 'hassan@abditrans.test'),    750000.00, 'NEW',         CURRENT_DATE + 60, NOW() - INTERVAL '2 days'),
    ('Pilot support package',
        (SELECT id FROM customers WHERE email = 'kevin@barasabuild.test'),    45000.00, 'LOST',        CURRENT_DATE - 20, NOW() - INTERVAL '50 days'),
    ('Renewal: pharmacy support',
        (SELECT id FROM customers WHERE email = 'joyce@atienopharma.test'),   60000.00, 'PROPOSAL',    CURRENT_DATE + 21, NOW() - INTERVAL '5 days'),
    ('Unassigned inbound enquiry',
        NULL,                                                                 20000.00, 'NEW',         NULL,              NOW() - INTERVAL '1 day');

-- Activities
INSERT INTO activities (title, related_to, activity_type, due_at, status, notes, created_by, created_at) VALUES
    ('Intro call with Grace Wanjiru',      'Lead: Savanna Foods',           'CALL',    NOW() + INTERVAL '1 day',   'PENDING',   'Confirm budget and timeline.',
        (SELECT id FROM users WHERE email = 'amina@aum.test'),   NOW() - INTERVAL '1 day'),
    ('Send proposal to Kevin Barasa',      'Deal: Site office fit-out',     'EMAIL',   NOW() + INTERVAL '2 days',  'PENDING',   'Attach revised pricing sheet.',
        (SELECT id FROM users WHERE email = 'brian@aum.test'),   NOW() - INTERVAL '2 days'),
    ('Contract review meeting',            'Deal: Annual supply contract',  'MEETING', NOW() + INTERVAL '4 days',  'PENDING',   'Legal to join.',
        (SELECT id FROM users WHERE email = 'admin@aum.test'),   NOW() - INTERVAL '3 days'),
    ('Follow up with Fatuma Hassan',       'Lead: Coastline Travel',        'CALL',    NOW() - INTERVAL '1 day',   'PENDING',   'Overdue: she asked for a callback.',
        (SELECT id FROM users WHERE email = 'cynthia@aum.test'), NOW() - INTERVAL '4 days'),
    ('Onboarding session for Atieno Pharmacy','Customer: Atieno Pharmacy',  'MEETING', NOW() - INTERVAL '9 days',  'COMPLETED', 'Went well; training booked.',
        (SELECT id FROM users WHERE email = 'amina@aum.test'),   NOW() - INTERVAL '15 days'),
    ('Prepare Q4 pipeline report',         '',                              'TASK',    NOW() + INTERVAL '7 days',  'PENDING',   '',
        (SELECT id FROM users WHERE email = 'admin@aum.test'),   NOW() - INTERVAL '1 day'),
    ('Demo for Sunrise Academy',           'Deal: School management system','MEETING', NOW() + INTERVAL '10 days', 'PENDING',   'Bring sample timetable module.',
        (SELECT id FROM users WHERE email = 'brian@aum.test'),   NOW() - INTERVAL '2 days'),
    ('Thank-you email to Linda Chebet',    'Lead: Rift Valley Dairy',       'EMAIL',   NOW() - INTERVAL '28 days', 'COMPLETED', '',
        NULL,                                                                                               NOW() - INTERVAL '30 days');

-- Reports
INSERT INTO reports (title, date_from, date_to, format, created_by, created_at) VALUES
    ('Q3 Sales Summary',        '2026-07-01', '2026-09-30', 'PDF', (SELECT id FROM users WHERE email = 'admin@aum.test'), NOW() - INTERVAL '60 days'),
    ('October Lead Export',     '2026-10-01', '2026-10-31', 'CSV', (SELECT id FROM users WHERE email = 'amina@aum.test'), NOW() - INTERVAL '35 days'),
    ('November Deals Overview', '2026-11-01', '2026-11-30', 'PDF', (SELECT id FROM users WHERE email = 'brian@aum.test'), NOW() - INTERVAL '4 days');

COMMIT;
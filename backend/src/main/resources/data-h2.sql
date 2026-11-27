-- ============================================================
-- Subscript demo data for the H2 cloud-demo profile.
-- Mirrors database/seed.sql; dates are relative to the boot day
-- (H2 syntax: DATEADD('DAY', n, CURRENT_DATE)), so one renewal is
-- today, one is overdue and several are upcoming.
-- ============================================================

INSERT INTO subscriptions
    (name, category, amount, currency, billing_frequency, start_date,
     next_renewal_date, payment_method, status, reminder_days, notes)
VALUES
    -- Renewal 2 days out (within the 3-day reminder window)
    ('Netflix', 'ENTERTAINMENT', 649.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -400, CURRENT_DATE), DATEADD('DAY', 2, CURRENT_DATE),
     'UPI', 'ACTIVE', 3, 'Family plan - shared with Aditi and Rohan'),

    -- Due today (reminder window 1 day)
    ('YouTube Premium', 'ENTERTAINMENT', 149.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -220, CURRENT_DATE), CURRENT_DATE,
     'UPI', 'ACTIVE', 1, 'Ad-free videos and YouTube Music'),

    -- Renewal tomorrow
    ('Xbox Game Pass Ultimate', 'GAMING', 549.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -150, CURRENT_DATE), DATEADD('DAY', 1, CURRENT_DATE),
     'Credit Card', 'ACTIVE', 3, 'Cancelled once the library got repetitive'),

    -- Renewal 9 days out
    ('Spotify Premium', 'MUSIC', 119.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -520, CURRENT_DATE), DATEADD('DAY', 9, CURRENT_DATE),
     'Credit Card', 'ACTIVE', 3, 'Student discount applied'),

    -- Overdue by 4 days (still ACTIVE -> shows the Overdue reminder state)
    ('Google One 200GB', 'CLOUD_STORAGE', 130.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -300, CURRENT_DATE), DATEADD('DAY', -4, CURRENT_DATE),
     'UPI', 'ACTIVE', 3, 'Backs up phone photos automatically'),

    -- Yearly plan renewing in 22 days
    ('Disney+ Hotstar', 'ENTERTAINMENT', 1499.00, 'INR', 'YEARLY',
     DATEADD('DAY', -343, CURRENT_DATE), DATEADD('DAY', 22, CURRENT_DATE),
     'Credit Card', 'ACTIVE', 7, 'IPL season only, honestly'),

    -- Quarterly plan renewing in 40 days
    ('Coursera Plus', 'EDUCATION', 3999.00, 'INR', 'QUARTERLY',
     DATEADD('DAY', -80, CURRENT_DATE), DATEADD('DAY', 40, CURRENT_DATE),
     'Credit Card', 'ACTIVE', 7, 'Worth it only during certification sprints'),

    -- Quarterly plan renewing in 5 days
    ('cultpass Elite', 'FITNESS', 5999.00, 'INR', 'QUARTERLY',
     DATEADD('DAY', -85, CURRENT_DATE), DATEADD('DAY', 5, CURRENT_DATE),
     'UPI', 'ACTIVE', 7, 'Gym + at-home workouts'),

    -- Weekly plan (monthly equivalent = 90 * 52 / 12 = 390)
    ('Newspaper Delivery', 'LIFESTYLE', 90.00, 'INR', 'WEEKLY',
     DATEADD('DAY', -120, CURRENT_DATE), DATEADD('DAY', 4, CURRENT_DATE),
     'Cash', 'ACTIVE', 3, 'Weekend edition, paid to the paper boy'),

    -- Yearly plan renewing in 80 days
    ('Canva Pro', 'PRODUCTIVITY', 3999.00, 'INR', 'YEARLY',
     DATEADD('DAY', -285, CURRENT_DATE), DATEADD('DAY', 80, CURRENT_DATE),
     'Credit Card', 'ACTIVE', 7, NULL),

    -- Monthly plan renewing in 14 days
    ('iCloud+ 50GB', 'CLOUD_STORAGE', 75.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -200, CURRENT_DATE), DATEADD('DAY', 14, CURRENT_DATE),
     'UPI', 'ACTIVE', 3, NULL),

    -- Paused subscriptions (excluded from spending and reminders)
    ('Audible', 'LIFESTYLE', 199.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -310, CURRENT_DATE), DATEADD('DAY', 11, CURRENT_DATE),
     'Credit Card', 'PAUSED', 3, 'Paused until exams are over'),

    ('Notion Plus', 'PRODUCTIVITY', 830.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -95, CURRENT_DATE), DATEADD('DAY', 3, CURRENT_DATE),
     'Credit Card', 'PAUSED', 3, 'Free plan is enough for now'),

    -- Cancelled (excluded from every calculation)
    ('Adobe Creative Cloud', 'PRODUCTIVITY', 1675.00, 'INR', 'MONTHLY',
     DATEADD('DAY', -500, CURRENT_DATE), DATEADD('DAY', 6, CURRENT_DATE),
     'Credit Card', 'CANCELLED', 3, 'Switched to Canva Pro - much cheaper');

-- Demo budget puts active spend near 97% utilisation so the
-- budget bar shows the "approaching limit" state.
UPDATE budget SET monthly_limit = 6000.00 WHERE id = 1;

-- ============================================================
-- Subscript schema for the H2 cloud-demo profile (MySQL mode).
-- Mirrors database/schema.sql; H2 differences:
--   no CREATE DATABASE/USE, no ON UPDATE CURRENT_TIMESTAMP.
-- Loaded by Spring SQL init on every startup (in-memory DB).
-- ============================================================

CREATE TABLE IF NOT EXISTS subscriptions (
    id                 BIGINT        NOT NULL AUTO_INCREMENT,
    name               VARCHAR(100)  NOT NULL,
    category           VARCHAR(50)   NOT NULL,
    amount             DECIMAL(10,2) NOT NULL,
    currency           VARCHAR(8)    NOT NULL DEFAULT 'INR',
    billing_frequency  VARCHAR(20)   NOT NULL,
    start_date         DATE          NOT NULL,
    next_renewal_date  DATE          NOT NULL,
    payment_method     VARCHAR(50)   NULL,
    status             VARCHAR(20)   NOT NULL DEFAULT 'ACTIVE',
    reminder_days      INT           NOT NULL DEFAULT 3,
    notes              VARCHAR(500)  NULL,
    created_at         DATETIME(6)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at         DATETIME(6)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),

    CONSTRAINT chk_subscriptions_category
        CHECK (category IN ('ENTERTAINMENT','MUSIC','EDUCATION','PRODUCTIVITY',
                            'LIFESTYLE','FITNESS','GAMING','CLOUD_STORAGE','OTHER')),
    CONSTRAINT chk_subscriptions_frequency
        CHECK (billing_frequency IN ('WEEKLY','MONTHLY','QUARTERLY','YEARLY')),
    CONSTRAINT chk_subscriptions_status
        CHECK (status IN ('ACTIVE','PAUSED','CANCELLED')),
    CONSTRAINT chk_subscriptions_amount
        CHECK (amount >= 0),
    CONSTRAINT chk_subscriptions_reminder_days
        CHECK (reminder_days BETWEEN 1 AND 30)
);

CREATE INDEX IF NOT EXISTS idx_subscriptions_status
    ON subscriptions (status);

CREATE INDEX IF NOT EXISTS idx_subscriptions_next_renewal
    ON subscriptions (next_renewal_date);

CREATE INDEX IF NOT EXISTS idx_subscriptions_category
    ON subscriptions (category);

CREATE TABLE IF NOT EXISTS budget (
    id            INT           NOT NULL,
    monthly_limit DECIMAL(10,2) NOT NULL,
    updated_at    DATETIME(6)   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),

    CONSTRAINT chk_budget_limit
        CHECK (monthly_limit >= 0)
);

-- Guarded insert: safe even if the profile is later switched to file mode.
INSERT INTO budget (id, monthly_limit)
SELECT 1, 0.00 WHERE NOT EXISTS (SELECT 1 FROM budget WHERE id = 1);

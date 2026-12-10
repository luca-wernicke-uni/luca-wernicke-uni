-- ============================================================
-- Gym Management System - Constraints
-- ============================================================

ALTER TABLE members
    -- C-01
    ADD CONSTRAINT chk_members_status
        CHECK (status IN ('active', 'inactive')),
    -- C-02
    ADD CONSTRAINT chk_members_email_format
        CHECK (email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'),
    -- C-03
    ADD CONSTRAINT chk_members_phone_format
        CHECK (phone ~ '^\+?[0-9 -]{6,20}$');

ALTER TABLE subscriptions
    -- C-04
    ADD CONSTRAINT chk_subscriptions_price
        CHECK (price >= 0),
    -- C-05
    ADD CONSTRAINT chk_subscriptions_dates
        CHECK (end_date IS NULL OR end_date >= start_date);

ALTER TABLE payments
    -- C-06
    ADD CONSTRAINT chk_payments_amount
        CHECK (amount > 0),
    -- C-07
    ADD CONSTRAINT chk_payments_period_first_day
        CHECK (EXTRACT(DAY FROM period) = 1);

ALTER TABLE employees
    -- C-08
    ADD CONSTRAINT chk_employees_email_format
        CHECK (email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');

ALTER TABLE trainers
    -- C-09
    ADD CONSTRAINT chk_trainers_email_format
        CHECK (email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');

ALTER TABLE courses
    -- C-10
    ADD CONSTRAINT chk_courses_max_capacity
        CHECK (max_capacity > 0);

ALTER TABLE repairs
    -- C-11
    ADD CONSTRAINT chk_repairs_price
        CHECK (price >= 0);

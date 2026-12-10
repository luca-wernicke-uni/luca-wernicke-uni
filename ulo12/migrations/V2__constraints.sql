-- ============================================================
-- Gym Management System - Constraints
-- ============================================================

SET search_path TO ${schema_fitpoint};

ALTER TABLE members
    -- C-01
    ADD CONSTRAINT chk_members_status
        CHECK (status IN ('active', 'inactive'));

ALTER TABLE subscriptions
    -- C-02
    ADD CONSTRAINT chk_subscriptions_price
        CHECK (price >= 0),
    -- C-03
    ADD CONSTRAINT chk_subscriptions_dates
        CHECK (end_date IS NULL OR end_date >= start_date);

ALTER TABLE payments
    -- C-04
    ADD CONSTRAINT chk_payments_amount
        CHECK (amount > 0),
    -- C-05
    ADD CONSTRAINT chk_payments_period_first_day
        CHECK (EXTRACT(DAY FROM period) = 1);

ALTER TABLE courses
    -- C-06
    ADD CONSTRAINT chk_courses_max_capacity
        CHECK (max_capacity > 0);

ALTER TABLE repairs
    -- C-07
    ADD CONSTRAINT chk_repairs_price
        CHECK (price >= 0);

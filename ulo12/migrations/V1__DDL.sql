-- ============================================================
-- Gym Management System - PostgreSQL DDL
-- ============================================================
-- All tables live in their own schema, which PostgREST exposes
-- (PGRST_DB_SCHEMAS in compose.yml). To start over, rebuild the
-- database with: docker compose down -v && docker compose up -d

CREATE SCHEMA ${schema_fitpoint};
SET search_path TO ${schema_fitpoint};

-- ============================================================


CREATE TABLE members (
    member_id     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    member_no     VARCHAR(30) NOT NULL UNIQUE,
    first_name    VARCHAR(100) NOT NULL,
    last_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(255) UNIQUE,
    phone         VARCHAR(50),
    status        VARCHAR(20) NOT NULL DEFAULT 'active',
    joined_at     DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE subscriptions (
    subscription_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    member_id       UUID NOT NULL REFERENCES members(member_id) ON DELETE CASCADE,
    plan_name       VARCHAR(100) NOT NULL,
    price           NUMERIC(8,2) NOT NULL,
    start_date      DATE NOT NULL,
    end_date        DATE
);

-- One row per paid month; period is the first day of that month
CREATE TABLE payments (
    payment_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    subscription_id UUID NOT NULL REFERENCES subscriptions(subscription_id) ON DELETE CASCADE,
    period          DATE NOT NULL,
    amount          NUMERIC(8,2) NOT NULL,
    paid_on         DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (subscription_id, period)
);

CREATE TABLE employees (
    employee_id   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name    VARCHAR(100) NOT NULL,
    last_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(255) UNIQUE
);

CREATE TABLE trainers (
    trainer_id    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name    VARCHAR(100) NOT NULL,
    last_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(255) UNIQUE
);

CREATE TABLE gyms (
    gym_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name          VARCHAR(100) NOT NULL UNIQUE,
    owner_id      UUID NOT NULL REFERENCES employees(employee_id)
);

-- ============================================================
-- Link Tables
-- ============================================================

CREATE TABLE employees_gyms (
    gym_id        BIGINT REFERENCES gyms(gym_id) ON DELETE CASCADE,
    employee_id   UUID REFERENCES employees(employee_id) ON DELETE CASCADE,
    PRIMARY KEY (gym_id, employee_id)
);

CREATE TABLE courses (
    course_id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    gym_id        BIGINT NOT NULL REFERENCES gyms(gym_id) ON DELETE CASCADE,
    trainer_id    UUID REFERENCES trainers(trainer_id),
    name          VARCHAR(100) NOT NULL,
    starts_at     TIMESTAMP NOT NULL,
    max_capacity  INT NOT NULL
);

CREATE TABLE members_courses (
    member_id     UUID REFERENCES members(member_id) ON DELETE CASCADE,
    course_id     BIGINT REFERENCES courses(course_id) ON DELETE CASCADE,
    PRIMARY KEY (member_id, course_id)
);

CREATE TABLE trainers_members (
    trainer_id    UUID REFERENCES trainers(trainer_id) ON DELETE CASCADE,
    member_id     UUID REFERENCES members(member_id) ON DELETE CASCADE,
    PRIMARY KEY (trainer_id, member_id)
);

-- ============================================================
-- Equipment
-- ============================================================

CREATE TABLE equipment (
    equipment_id  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    gym_id        BIGINT NOT NULL REFERENCES gyms(gym_id) ON DELETE CASCADE,
    name          VARCHAR(100) NOT NULL
);

CREATE TABLE repairs (
    repair_id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    equipment_id  BIGINT NOT NULL REFERENCES equipment(equipment_id) ON DELETE CASCADE,
    repaired_on   DATE NOT NULL DEFAULT CURRENT_DATE,
    description   VARCHAR(255) NOT NULL,
    price         NUMERIC(8,2)
);

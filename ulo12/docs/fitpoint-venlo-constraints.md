# FitPoint Venlo Constraints
Luca Wernicke - 10 December 2026

Sources: [fitpoint-venlo-user-stories](fitpoint-venlo-user-stories.md), [fitpoint-venlo-test-scenarios](fitpoint-venlo-test-scenarios.md) and the DDL script `migrations/V1_DDL.sql`.

Primary keys, mandatory columns (NOT NULL), unique values and foreign keys are defined inline in the DDL script. The CHECK constraints below are added by name in `migrations/V2__constraints.sql`, which runs after the DDL script.

## Part 1: Constraints in words

| ID   | Table         | Rule                                                                                  | Type           | Data that breaks it                                          | Enforced by                                    |
| ---- | ------------- | ------------------------------------------------------------------------------------- | -------------- | ------------------------------------------------------------ | ---------------------------------------------- |
| C-01 | members       | A member's status is either active or inactive                                        | Allowed values | Kevin Smeets with status "paused"                            | CHECK `chk_members_status`                     |
| C-02 | subscriptions | A subscription's price is not negative                                                | Limit          | Monthly subscription for Nina at €-39.50                     | CHECK `chk_subscriptions_price`                |
| C-03 | subscriptions | A subscription does not end before it starts                                          | Limit          | Starts on 01-12-2026, ends on 01-11-2026                     | CHECK `chk_subscriptions_dates`                |
| C-04 | payments      | A payment's amount is more than zero                                                  | Limit          | Kevin pays €0.00 for November                                | CHECK `chk_payments_amount`                    |
| C-05 | payments      | The paid period is the first day of a month (one payment row per month)               | Allowed values | Payment for period 21-11-2026 instead of 01-11-2026          | CHECK `chk_payments_period_first_day`          |
| C-06 | courses       | A class has room for at least one participant                                         | Limit          | Rowing class on Tue 24-11 18:00 with max 0                   | CHECK `chk_courses_max_capacity`               |
| C-07 | repairs       | A repair's price is not negative                                                      | Limit          | Repair "chain tightened" on rowing machine 2 at €-20.00      | CHECK `chk_repairs_price`                      |

A CHECK constraint lets NULL pass, so the optional columns (e-mail, phone, subscription end date, repair price) can still be left empty.

### Rules a CHECK constraint cannot enforce

A CHECK constraint only sees the row being saved, so these rules from the user stories need something else:

- **A class is not overbooked** ([US-13](fitpoint-venlo-user-stories.md#us-13), TS-20): the number of rows in `members_courses` for a class may not exceed its `max_capacity`. Counting other rows needs a trigger.
- **Personal training sessions do not overlap** ([US-11](fitpoint-venlo-user-stories.md#us-11), TS-14): there is no sessions table yet. Once there is, an EXCLUDE constraint on trainer and time range can block overlapping slots.

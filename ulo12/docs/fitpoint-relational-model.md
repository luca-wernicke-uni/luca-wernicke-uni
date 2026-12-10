# FitPoint – Relational Model

members(m̲e̲m̲b̲e̲r̲_̲i̲d̲, member_no, first_name, last_name, email, phone, status, joined_at)  
subscriptions(s̲u̲b̲s̲c̲r̲i̲p̲t̲i̲o̲n̲_̲i̲d̲, plan_name, price, start_date, end_date, ↑member_id)  
payments(p̲a̲y̲m̲e̲n̲t̲_̲i̲d̲, period, amount, paid_on, ↑subscription_id)  
employees(e̲m̲p̲l̲o̲y̲e̲e̲_̲i̲d̲, first_name, last_name, email)  
trainers(t̲r̲a̲i̲n̲e̲r̲_̲i̲d̲, first_name, last_name, email)  
gyms(g̲y̲m̲_̲i̲d̲, name, ↑owner_id)  
courses(c̲o̲u̲r̲s̲e̲_̲i̲d̲, name, starts_at, max_capacity, ↑gym_id, ↑trainer_id)  
equipment(e̲q̲u̲i̲p̲m̲e̲n̲t̲_̲i̲d̲, name, ↑gym_id)  
repairs(r̲e̲p̲a̲i̲r̲_̲i̲d̲, repaired_on, description, price, ↑equipment_id)  
employees_gyms(↑g̲y̲m̲_̲i̲d̲, ↑e̲m̲p̲l̲o̲y̲e̲e̲_̲i̲d̲)  
members_courses(↑m̲e̲m̲b̲e̲r̲_̲i̲d̲, ↑c̲o̲u̲r̲s̲e̲_̲i̲d̲)  
trainers_members(↑t̲r̲a̲i̲n̲e̲r̲_̲i̲d̲, ↑m̲e̲m̲b̲e̲r̲_̲i̲d̲)

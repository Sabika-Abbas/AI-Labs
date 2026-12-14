% ==========================================
% FACTS: Salaries (All Salaries are in rupees)
% ==========================================
salary("Kamran", 150000).
salary("Lubna", 55000).
salary("Maaz", 90000).
salary("Nida", 130000).
salary("Owais", 50000).

% ==========================================
% FACTS: Performance
% ==========================================
performance("Kamran", "Medium").
performance("Lubna", "High").
performance("Maaz", "High").
performance("Nida", "High").
performance("Owais", "Medium").

% ==========================================
% RULES: Salary Rules
% ==========================================
% High paid if salary > 120,000
high_paid(Name) :- salary(Name, Sal), Sal > 120000.

% Low paid if salary < 60,000
low_paid(Name) :- salary(Name, Sal), Sal < 60000.

% Salary above 80,000
salary_above_80(Name) :- salary(Name, Sal), Sal > 80000.

% ==========================================
% RULES: Performance Rules
% ==========================================
% High performance if performance is "High"
high_performance(Name) :- performance(Name, "High").

% Low performance if performance is NOT "High" (uses negation \+)
low_performance(Name) :- \+ performance(Name, "High").

% ==========================================
% RULES: Expert Decisions (Logic)
% ==========================================
% Deserve raise: If low paid AND high performance
deserve_raise(Name) :- low_paid(Name), high_performance(Name).

% Review: If high paid AND NOT high performance
review(Name) :- high_paid(Name), \+ high_performance(Name).
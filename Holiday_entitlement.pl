% Lab 11 Exercise 1: Holiday Entitlement Expert System

% --- Top-level Calculation Rule ---
calculate_holidays(Age, Service, TotalDays) :-
    base_leave(Base),
    tier_bonus(Age, Service, TierExtra),
    seniority_bonus(Age, Service, SeniorExtra),
    TotalDays is Base + TierExtra + SeniorExtra.

% Base leave entitlement for all employees
base_leave(22).

% --- Tier Bonus: +5 days, +2 days, or 0 days ---

% Tier 1 (+5 days): Age < 18 OR Age >= 60 OR Service >= 30
tier_bonus(Age, _, 5) :- Age < 18, !.
tier_bonus(Age, _, 5) :- Age >= 60, !.
tier_bonus(_, Service, 5) :- Service >= 30, !.

% Tier 2 (+2 days): 15 =< Service < 30 OR Age >= 45
tier_bonus(_, Service, 2) :- Service >= 15, Service < 30, !.
tier_bonus(Age, _, 2) :- Age >= 45, !.

% Default: No tier bonus
tier_bonus(_, _, 0).


% --- Seniority Bonus: +3 days on top ---
% Awarded if BOTH Service >= 30 AND Age >= 60
seniority_bonus(Age, Service, 3) :-
    Service >= 30,
    Age >= 60, !.
seniority_bonus(_, _, 0).


% --- Interactive Console Interface ---
start :-
    write('==========================================='), nl,
    write('       HOLIDAY ENTITLEMENT SYSTEM          '), nl,
    write('==========================================='), nl,
    write('Enter employee age: '), nl,
    read(Age),
    write('Enter years of service: '), nl,
    read(Service),
    nl,
    calculate_holidays(Age, Service, TotalDays),
    write('--- Entitlement Summary ---'), nl,
    write('Base holidays: 22 days'), nl,
    write('Total holiday entitlement: '), write(TotalDays), write(' days.'), nl,
    write('==========================================='), nl.
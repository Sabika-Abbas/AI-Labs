% Interactive entry point
start_holiday :-
    write('Enter employee age: '),
    read(Age),
    write('Enter years of service: '),
    read(Service),
    holiday_entitlement(Age, Service, TotalDays),
    format('Total holiday entitlement: ~w days.~n', [TotalDays]).

% Main calculation predicate
holiday_entitlement(Age, Service, TotalDays) :-
    Base = 22,
    extra_days_rule1(Age, Service, Extra1),
    extra_days_rule2(Age, Service, Extra2),
    TotalDays is Base + Extra1 + Extra2.

% 5 extra days: younger than 18, at least 60, or at least 30 years of service
% Cut (!) ensures the 2 extra days rule below is not combined with the 5 extra days
extra_days_rule1(Age, Service, 5) :-
    (Age < 18 ; Age >= 60 ; Service >= 30), !.

% 2 extra days: 15 to 29 years of service, or aged 45 or older
extra_days_rule1(Age, Service, 2) :-
    ((Service >= 15, Service < 30) ; Age >= 45), !.

% Otherwise, no extra days from the first criteria
extra_days_rule1(_, _, 0).

% 3 extra days on top of additional days already supplied:
% For employees with at least 30 years of service and aged 60 or more
% (Note: Change the comma ',' to a semicolon ';' if your instructor treats "and also" as OR)
extra_days_rule2(Age, Service, 3) :-
    Service >= 30,
    Age >= 60, !.

extra_days_rule2(_, _, 0).
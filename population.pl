% ==========================================
% FACTS: City Populations
% ==========================================
population(karachi, 1500000).
population(lahore, 11000000).
population(islamabad, 2000000).
population(quetta, 1000000).
population(peshawar, 2500000).

% ==========================================
% RULES
% ==========================================
% A city is large if population > 5,000,000
large_city(X) :- 
    population(X, P), 
    P > 5000000.

% A city is small if population < 3,000,000
small_city(X) :- 
    population(X, P), 
    P < 3000000.

% New rule: Population greater than 2,000,000
pop_above_2m(X) :-
    population(X, P),
    P > 2000000.
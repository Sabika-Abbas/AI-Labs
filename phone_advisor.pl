% Facts: Phone Prices
phone(galaxy, 90).
phone(redmi, 35).
phone(pixel, 110).
phone(nokia, 25).
phone(infinix, 45).

% Facts: Phone Ratings
rating(galaxy, high).
rating(redmi, high).
rating(pixel, medium).
rating(nokia, low).
rating(infinix, medium).

% Rules
expensive(X) :- phone(X, P), P > 80.
cheap(X) :- phone(X, P), P < 40.

good_deal(X) :- cheap(X), rating(X, high).
overpriced(X) :- expensive(X), \+ rating(X, high).
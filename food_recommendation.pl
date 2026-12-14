% Facts: Calories
calorie('Biryani', 800).
calorie('Salad', 150).
calorie('Pizza', 700).
calorie('Soup', 200).
calorie('Kebab', 450).

% Facts: Taste Profile
taste('Biryani', 'high').
taste('Salad', 'medium').
taste('Pizza', 'medium').
taste('Soup', 'high').
taste('Kebab', 'high').

% Rules
heavy(X) :- calorie(X, C), C > 600.
light(X) :- calorie(X, C), C < 300.

healthy_pick(X) :- light(X), taste(X, T), T == 'high'.
treat_only(X) :- heavy(X), taste(X, T), T \= 'high'.
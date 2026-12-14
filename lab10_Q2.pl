% 1. Hot + Dry -> Always Don't Go!
walk('hot+dry', _, _, _, 'Don\'t Go!') :- !.

% 2. Limitations = Yes -> Always Don't Go! (For hot+windy & cold+wet)
walk(_, yes, _, _, 'Don\'t Go!') :- !.

% 3. Safe Time = No -> Always Don't Go! (For limitations = no)
walk(_, no, no, _, 'Don\'t Go!') :- !.

% 4. Safe Time = Yes & Limitations = No -> Check Energy
walk(_, no, yes, high, 'go for walk') :- !.
walk(_, no, yes, moderate, '15-20 min walk') :- !.
walk(_, no, yes, low, 'Gentle stroll') :- !.

% --- Input lene ke liye Start Rule ---
start :-
    nl, write('Weather? (hot+dry / hot+windy / cold+wet): '), read(W),
    write('Physical Limitations? (yes/no): '), read(L),
    write('Safe Time? (yes/no): '), read(S),
    write('Energy Level? (high/moderate/low): '), read(E),
    
    walk(W, L, S, E, Decision),
    nl, write('>>> DECISION: '), write(Decision), nl.
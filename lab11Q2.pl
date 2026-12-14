% Interactive entry point
start:-
    writeln('--- Medical Diagnosis System ---'),
    writeln('Available symptoms:'),
    writeln('  1. dry_cough'),
    writeln('  2. general_malaise'),
    writeln('  3. fever'),
    writeln('  4. running_nose'),
    writeln('  5. sneezing'),
    writeln('  6. breathless'),
    writeln('  7. wheezing'),
    writeln('Enter selected symptom numbers as a Prolog list (e.g., [1, 2]. or []. for none):'),
    read(InputList),
    sort(InputList, Symptoms),
    diagnose(Symptoms).

% Rule 1: User selects nothing
diagnose([]) :-
    writeln('Guess you are ok'), !.

% Rule 2: Dry cough (1) and general malaise (2), but no fever
diagnose([1, 2]) :-
    writeln('Diagnosis: You may have Influenza.'), !.

% Rule 3: Dry cough (1), general malaise (2), and fever (3)
diagnose([1, 2, 3]) :-
    writeln('Diagnosis: You may have Laryngitis.'), !.

% Rule 4: Running nose (4) and sneezing (5) -> ask about allergies
diagnose([4, 5]) :-
    write('Do you have any allergies? (yes/no): '),
    read(Allergy),
    check_allergies(Allergy), !.

% Rule 5: Breathless (6) and wheezing (7)
diagnose([6, 7]) :-
    writeln('Diagnosis: You may have Asthma.'), !.

% Rule 6: Any other combination of symptoms
diagnose(_) :-
    writeln('Diagnosis: Can\'t diagnose.').

% Sub-rules for allergy check
check_allergies(yes) :-
    writeln('Diagnosis: You may have Hay fever.').
check_allergies(no) :-
    writeln('Diagnosis: You may have Common cold.').
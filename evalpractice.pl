
decision(_, _, _, _, Action) :-
    nl,
    write('FINAL DECISION: '), write(Action), nl.
start:-
    write('How is the weather? (hot+dry , hot+windy , cold+wet): '), nl,
    read(Weather),
    nl,

    (Weather== 'hot+dry' ->
        decision(Weather, _, _, _, 'don\'t go');
    
    Weather == 'hot+windy' ->
        write('Do you have any physical limitations? (yes/no): '), nl,
        read(Physical),
        nl,
        (Physical == yes ->
            decision(Weather, Physical, _, _, 'don\'t go');
        Physical == no ->
            write('Do you have safe time? (yes/no): '), nl,
            read(Safetime),
            nl,
            (Safetime == yes ->
                write('What\'s your energy level? (high/moderate/low): '),nl,
                read(Energy),
                nl,
                (Energy == high ->
                    decision(Weather, Physical, Safetime, Energy, 'Go for walk');
                
                Energy == moderate ->
                    decision(Weather, Physical, Safetime, Energy, '15-20 min walk');
                
                Energy == low ->
                    decision(Weather, Physical, Safetime, Energy, 'Gentle stroll')
                );
            
            Safetime == no ->
                decision(Weather, Physical, Safetime, _, 'Don\'t go!')
            )
        );
    
    Weather == 'cold+wet' ->
        write('Do you have any physical limitations? (yes/no): '),
        read(Physical),
        nl,
        (Physical == yes ->
            decision(Weather, Physical, _, _, 'don\'t go');
        
        Physical == no ->
            write('Do you have safe time? (yes/no): '),
            read(Safetime),
            nl,
            (Safetime == yes ->
                write('What\'s your energy level? (high/moderate/low): '),
                read(Energy),
                nl,
                (Energy == high ->
                    decision(Weather, Physical, Safetime, Energy, 'Go for walk');
                
                Energy == moderate ->
                    decision(Weather, Physical, Safetime, Energy, '15-20 min walk');
                
                Energy == low ->
                    decision(Weather, Physical, Safetime, Energy, 'Gentle stroll')
                );
            
            Safetime == no ->
                decision(Weather, Physical, Safetime, _, 'Don\'t go!')
            )
        )
    ).
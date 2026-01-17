


isList([_|_]).
isList([]).




ta_slot_assignment([], [], _).
ta_slot_assignment([ta(Name, Load)|T], [ta(Name, NewLoad)|RemTAs], Name) :-
    NewLoad is Load - 1,
    NewLoad >= 0,
    ta_slot_assignment(T, RemTAs, Name).
ta_slot_assignment([H|T], [H|RemTAs], Name) :-
	H \= ta(Name, _),
    ta_slot_assignment(T, RemTAs, Name).
	
	
	

slot_assignment(0, TAs, TAs, []).
slot_assignment(LabsNum, TAs, RemTAs, [Name|T1]):-
    LabsNum > 0,
    select(ta(Name, Load), TAs, TAs1),
	append([ta(Name,Load)], TAs1,TAs2),
    ta_slot_assignment(TAs2, RemTAs1, Name),
    LabsNum1 is LabsNum - 1,
    slot_assignment(LabsNum1, RemTAs1, RemTAs, T1),
	\+ member(Name,T1).



	
	
count_occurrence(_, [], 0, []).
count_occurrence(Name, [H|T], Count, [H|T2]) :-
    H \= Name,
    count_occurrence(Name, T, Count, T2).
count_occurrence(Name, [Name|T], Count, T2) :-
    count_occurrence(Name, T, Count2, T2),
    Count is Count2 + 1.
	
max_slots_per_day([],_).
max_slots_per_day(DaySched,Max):-
	flatten_lists(DaySched, R),
	max_slots_per_day_helper(R,Max).

max_slots_per_day_helper([],_).	
max_slots_per_day_helper([H|T],Max):-
	count_occurrence(H, [H|T], C, R1),
	C=<Max,
	max_slots_per_day_helper(R1,Max).
	
flatten_lists(Lists, Flattened) :-
    append(Lists, FlatList),
    flatten(FlatList, Flattened).




day_schedule([],RT,RT,[]).
day_schedule([H|T], TAs,RemTAs, [Assignment1|Assignment]):-
	slot_assignment(H, TAs, RemTAs1, Assignment1),
	day_schedule(T, RemTAs1, RemTAs,Assignment).
	
	
week_schedule([],TAs,_,[]).
week_schedule([Day|Week],TAs,DayMax,[Assignment|WeekSched]):-
	day_schedule(Day, TAs, RemTAs, Assignment),
	max_slots_per_day(Assignment, DayMax),
	week_schedule(Week, RemTAs,DayMax,WeekSched).
	
	







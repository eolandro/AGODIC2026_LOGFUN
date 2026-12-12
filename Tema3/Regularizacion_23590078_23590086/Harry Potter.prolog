% ==========================================
% FAMILIA DELACOUR
% ==========================================

pareja("monsieur_delacour", "apolline_delacour").

progenitor("monsieur_delacour", "fleur_delacour").
progenitor("apolline_delacour", "fleur_delacour").
progenitor("monsieur_delacour", "gabrielle_delacour").
progenitor("apolline_delacour", "gabrielle_delacour").

% ==========================================
% FAMILIA WEASLEY
% ==========================================

pareja("arthur_weasley", "molly_prewett").

progenitor("arthur_weasley", "bill_weasley").
progenitor("molly_prewett", "bill_weasley").

progenitor("arthur_weasley", "charlie_weasley").
progenitor("molly_prewett", "charlie_weasley").

progenitor("arthur_weasley", "percy_weasley").
progenitor("molly_prewett", "percy_weasley").

progenitor("arthur_weasley", "fred_weasley").
progenitor("molly_prewett", "fred_weasley").

progenitor("arthur_weasley", "george_weasley").
progenitor("molly_prewett", "george_weasley").

progenitor("arthur_weasley", "ron_weasley").
progenitor("molly_prewett", "ron_weasley").

progenitor("arthur_weasley", "ginny_weasley").
progenitor("molly_prewett", "ginny_weasley").

% Bill y Fleur

pareja("bill_weasley", "fleur_delacour").

progenitor("bill_weasley", "victoire_weasley").
progenitor("fleur_delacour", "victoire_weasley").

progenitor("bill_weasley", "dominique_weasley").
progenitor("fleur_delacour", "dominique_weasley").

progenitor("bill_weasley", "louis_weasley").
progenitor("fleur_delacour", "louis_weasley").

% Percy y Audrey

pareja("percy_weasley", "audrey_weasley").

progenitor("percy_weasley", "molly_weasley_ii").
progenitor("audrey_weasley", "molly_weasley_ii").

progenitor("percy_weasley", "lucy_weasley").
progenitor("audrey_weasley", "lucy_weasley").

% George y Angelina

pareja("george_weasley", "angelina_johnson").

progenitor("george_weasley", "fred_weasley_ii").
progenitor("angelina_johnson", "fred_weasley_ii").

progenitor("george_weasley", "roxanne_weasley").
progenitor("angelina_johnson", "roxanne_weasley").

% ==========================================
% FAMILIA WEASLEY Y GRANGER
% ==========================================

pareja("ron_weasley", "hermione_granger").

progenitor("ron_weasley", "rose_weasley").
progenitor("hermione_granger", "rose_weasley").

progenitor("ron_weasley", "hugo_weasley").
progenitor("hermione_granger", "hugo_weasley").

% ==========================================
% FAMILIA POTTER
% ==========================================

pareja("james_potter", "lily_evans").

progenitor("james_potter", "harry_potter").
progenitor("lily_evans", "harry_potter").

pareja("harry_potter", "ginny_weasley").

progenitor("harry_potter", "james_sirius_potter").
progenitor("ginny_weasley", "james_sirius_potter").

progenitor("harry_potter", "albus_severus_potter").
progenitor("ginny_weasley", "albus_severus_potter").

progenitor("harry_potter", "lily_luna_potter").
progenitor("ginny_weasley", "lily_luna_potter").

% ==========================================
% FAMILIA DURSLEY Y EVANS
% ==========================================

pareja("vernon_dursley", "petunia_evans").

progenitor("vernon_dursley", "dudley_dursley").
progenitor("petunia_evans", "dudley_dursley").


% Dudley

pareja("dudley_dursley", "esposa_dudley").

% ==========================================
% FAMILIA BLACK Y ROSIER
% ==========================================

pareja("cygnus_black_iii", "druella_rosier").

progenitor("cygnus_black_iii", "bellatrix_black").
progenitor("druella_rosier", "bellatrix_black").

progenitor("cygnus_black_iii", "andromeda_black").
progenitor("druella_rosier", "andromeda_black").

progenitor("cygnus_black_iii", "narcissa_black").
progenitor("druella_rosier", "narcissa_black").

% Bellatrix y Rodolphus

pareja("bellatrix_black", "rodolphus_lestrange").

% Andromeda y Ted

pareja("andromeda_black", "ted_tonks").

progenitor("andromeda_black", "nymphadora_tonks").
progenitor("ted_tonks", "nymphadora_tonks").

% Nymphadora y Remus

pareja("nymphadora_tonks", "remus_lupin").

progenitor("nymphadora_tonks", "teddy_lupin").
progenitor("remus_lupin", "teddy_lupin").

% Narcissa y Lucius

pareja("narcissa_black", "lucius_malfoy").

progenitor("narcissa_black", "draco_malfoy").
progenitor("lucius_malfoy", "draco_malfoy").

% Draco y Astoria

pareja("draco_malfoy", "astoria_greengrass").

progenitor("draco_malfoy", "scorpius_malfoy").
progenitor("astoria_greengrass", "scorpius_malfoy").

% ==========================================
% FAMILIA BLACK
% ==========================================

pareja("orion_black", "walburga_black").

progenitor("orion_black", "sirius_black").
progenitor("walburga_black", "sirius_black").

progenitor("orion_black", "regulus_black").
progenitor("walburga_black", "regulus_black").

% ==========================================
% FAMILIA LONGBOTTOM
% ==========================================

pareja("mr_longbottom", "augusta_longbottom").

progenitor("mr_longbottom", "frank_longbottom").
progenitor("augusta_longbottom", "frank_longbottom").

pareja("frank_longbottom", "alice_longbottom").

progenitor("frank_longbottom", "neville_longbottom").
progenitor("alice_longbottom", "neville_longbottom").

pareja("neville_longbottom", "hannah_abbott").

% ==========================================
% FAMILIA LOVEGOOD Y SCAMANDER
% ==========================================

pareja("xenophilius_lovegood", "luna_mum").

progenitor("xenophilius_lovegood", "luna_lovegood").
progenitor("luna_mum", "luna_lovegood").

pareja("luna_lovegood", "rolf_scamander").

progenitor("luna_lovegood", "lorcan_scamander").
progenitor("rolf_scamander", "lorcan_scamander").

progenitor("luna_lovegood", "lysander_scamander").
progenitor("rolf_scamander", "lysander_scamander").

conyuge(A, B) :-
    pareja(A, B).

conyuge(A, B) :-
    pareja(B, A).

abuelo(A, B) :-
    progenitor(A, X),
    progenitor(X, B).

yerno(Ego, Persona) :-
    conyuge(Ego, Hija),
    progenitor(Persona, Hija).

bisnieto_a(Ego, Persona) :-
    progenitor(Persona, Hijo),
    progenitor(Hijo, Nieto),
    progenitor(Nieto, Ego).

sobrino_a_nieto(Ego, Persona) :-
    hermano(Persona, Hermano),
    progenitor(Hermano, Hijo),
    progenitor(Hijo, Ego).

abuelo_a(Ego, Persona) :-
    abuelo(Ego, Persona).

tio_bisabuelo_a(Ego, Persona) :-
    hermano(Ego, Bisabuelo),
    progenitor(Bisabuelo, Abuelo),
    progenitor(Abuelo, Padre),
    progenitor(Padre, Persona).

descendiente(EGO, PERSONA2) :-
    progenitor(PERSONA2, EGO).

descendiente(EGO, PERSONA2) :-
    progenitor(PERSONA2, X),
    descendiente(EGO, X).
    
descendientes(EGO, ListaDESCENDIENTES) :-
    findall(PERSONA, descendiente(PERSONA, EGO), ListaDESCENDIENTES).

%R004
seq0(0,R) :- R = 7.
seq0(N,R) :-
	N > 0, M is N - 1,
	seq0(M,RM),
	R is 2 * RM + 3.
	
	
%R006
badaboom(N,R) :-
	Q3 is N mod 3, Q5 is N mod 5,
	Q3 == 0, Q5 == 0,
	R = "Bada Boom!!".
badaboom(N,R) :-
	Q3 is N mod 3, Q5 is N mod 5,
	Q3 == 0, Q5 \== 0,
	R = "Bada".
badaboom(N,R) :-
	Q3 is N mod 3, Q5 is N mod 5,
	Q3 \== 0, Q5 == 0,
	R = "Boom!!".
badaboom(N,R) :-
	Q3 is N mod 3, Q5 is N mod 5,
	Q3 \== 0, Q5 \== 0,
	R = N.

%R007
lista_badaboom(N,L) :-
	lista_badaboom_aux(1,N,L).
lista_badaboom_aux(I,N,L) :-
	I > N,
	L = [].
lista_badaboom_aux(I,N,L) :-
	I =< N, badaboom(I,R),
	J is I + 1,
	lista_badaboom_aux(J,N,RR),
	L = [R|RR].
	
%R009
combina_listas([],L2,R) :- R = L2.
combina_listas([F|C],[],R) :- R = [F|C].
combina_listas([F|C],[G|D],R) :- 
	combina_listas(C,D,RR),
	R = [F,G|RR].
	
%R008
pirata([],PX,PY,RX,RY) :-
    RX = PX, RY = PY.
pirata(["A"|C],PX,PY,RX,RY) :-
    NY is PY + 1,
    pirata(C,PX,NY,RX,RY).
pirata(["V"|C],PX,PY,RX,RY) :-
    NY is PY - 1,
    pirata(C,PX,NY,RX,RY).
pirata([">"|C],PX,PY,RX,RY) :-
    NX is PX + 1,
    pirata(C,NX,PY,RX,RY).
pirata(["<"|C],PX,PY,RX,RY) :-
    NX is PX - 1,
    pirata(C,NX,PY,RX,RY).

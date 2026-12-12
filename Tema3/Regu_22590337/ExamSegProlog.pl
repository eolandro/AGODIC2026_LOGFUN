% ##R001##
% ##50##
%
% Arbol
%
% Tomando el arbol genealogico sugerido
% realice la base de conocimientos e implemente los siguientes
% predicados, siempre devuelven verdadero o falso
%
%
% yerno(Ego,Persona)
% bisnieto_a(Ego,Persona)
% sobrino_a_nieto(Ego,Persona)
% abuelo_a(Ego,Persona)
% tio_bisabuelo_a(Ego,Persona)
%
% https://es.wikipedia.org/wiki/Anexo:Nomenclatura_de_parentesco_en_espanol
%
% Notas: Pueden verificar en internet donde la imagen del arbol no sea muy clara.
%
% Si alguno predicado de los anteriores no es posible, agreguen las personas
% necesarias para poder ejecutar el predicado

progenitor("monsieur_delacour", "fleur").
progenitor("apolline_delacour", "fleur").
progenitor("monsieur_delacour", "gabrielle").
progenitor("apolline_delacour", "gabrielle").
progenitor("arthur", "bill").
progenitor("molly", "bill").
progenitor("arthur", "charlie").
progenitor("molly", "charlie").
progenitor("arthur", "percy").
progenitor("molly", "percy").
progenitor("arthur", "fred").
progenitor("molly", "fred").
progenitor("arthur", "george").
progenitor("molly", "george").
progenitor("arthur", "ron").
progenitor("molly", "ron").
progenitor("arthur", "ginny").
progenitor("molly", "ginny").
progenitor("bill", "victoire").
progenitor("fleur", "victoire").
progenitor("bill", "dominique").
progenitor("fleur", "dominique").
progenitor("bill", "louis").
progenitor("fleur", "louis").
progenitor("percy", "molly_ii").
progenitor("audrey", "molly_ii").
progenitor("percy", "lucy").
progenitor("audrey", "lucy").
progenitor("george", "fred_ii").
progenitor("angelina", "fred_ii").
progenitor("george", "roxanne").
progenitor("angelina", "roxanne").
progenitor("ron", "rose").
progenitor("hermione", "rose").
progenitor("ron", "hugo").
progenitor("hermione", "hugo").
progenitor("harry", "james_sirius").
progenitor("ginny", "james_sirius").
progenitor("harry", "albus_severus").
progenitor("ginny", "albus_severus").
progenitor("harry", "lily_luna").
progenitor("ginny", "lily_luna").
progenitor("james_potter", "harry").
progenitor("lily_evans", "harry").
progenitor("vernon_dursley", "dudley").
progenitor("petunia_evans", "dudley").
progenitor("pollux_black", "cygnus_black_iii").
progenitor("pollux_black", "walburga_black").
progenitor("cygnus_black_iii", "bellatrix").
progenitor("druella_rosier", "bellatrix").
progenitor("cygnus_black_iii", "andromeda").
progenitor("druella_rosier", "andromeda").
progenitor("cygnus_black_iii", "narcissa").
progenitor("druella_rosier", "narcissa").
progenitor("orion_black", "sirius_black").
progenitor("walburga_black", "sirius_black").
progenitor("orion_black", "regulus_black").
progenitor("walburga_black", "regulus_black").
progenitor("andromeda", "nymphadora_tonks").
progenitor("ted_tonks", "nymphadora_tonks").
progenitor("nymphadora_tonks", "teddy_lupin").
progenitor("remus_lupin", "teddy_lupin").
progenitor("narcissa", "draco").
progenitor("lucius_malfoy", "draco").
progenitor("draco", "scorpius").
progenitor("astoria_greengrass", "scorpius").
progenitor("xenophilius_lovegood", "luna").
progenitor("lunas_mum", "luna").
progenitor("luna", "lysander").
progenitor("rolf_scamander", "lysander").
progenitor("luna", "lorcan").
progenitor("rolf_scamander", "lorcan").
progenitor("mr_longbottom", "frank").
progenitor("augusta", "frank").
progenitor("frank", "neville").
progenitor("alice", "neville").

hombre("monsieur_delacour").
hombre("arthur").
hombre("bill").
hombre("charlie").
hombre("percy").
hombre("fred").
hombre("george").
hombre("ron").
hombre("louis").
hombre("fred_ii").
hombre("hugo").
hombre("james_potter").
hombre("harry").
hombre("james_sirius").
hombre("albus_severus").
hombre("vernon_dursley").
hombre("dudley").
hombre("pollux_black").
hombre("cygnus_black_iii").
hombre("orion_black").
hombre("sirius_black").
hombre("regulus_black").
hombre("rodolphus_lestrange").
hombre("ted_tonks").
hombre("remus_lupin").
hombre("teddy_lupin").
hombre("lucius_malfoy").
hombre("draco").
hombre("scorpius").
hombre("xenophilius_lovegood").
hombre("rolf_scamander").
hombre("lysander").
hombre("lorcan").
hombre("mr_longbottom").
hombre("frank").
hombre("neville").

mujer("apolline_delacour").
mujer("fleur").
mujer("gabrielle").
mujer("molly").
mujer("audrey").
mujer("angelina").
mujer("hermione").
mujer("ginny").
mujer("rose").
mujer("lily_luna").
mujer("molly_ii").
mujer("lucy").
mujer("roxanne").
mujer("victoire").
mujer("dominique").
mujer("lily_evans").
mujer("petunia_evans").
mujer("druella_rosier").
mujer("bellatrix").
mujer("andromeda").
mujer("narcissa").
mujer("walburga_black").
mujer("nymphadora_tonks").
mujer("astoria_greengrass").
mujer("lunas_mum").
mujer("luna").
mujer("augusta").
mujer("alice").
mujer("hannah_abbot").

casado("monsieur_delacour", "apolline_delacour").
casado("bill", "fleur").
casado("arthur", "molly").
casado("percy", "audrey").
casado("george", "angelina").
casado("ron", "hermione").
casado("harry", "ginny").
casado("james_potter", "lily_evans").
casado("vernon_dursley", "petunia_evans").
casado("cygnus_black_iii", "druella_rosier").
casado("orion_black", "walburga_black").
casado("bellatrix", "rodolphus_lestrange").
casado("andromeda", "ted_tonks").
casado("nymphadora_tonks", "remus_lupin").
casado("narcissa", "lucius_malfoy").
casado("draco", "astoria_greengrass").
casado("xenophilius_lovegood", "lunas_mum").
casado("luna", "rolf_scamander").
casado("mr_longbottom", "augusta").
casado("frank", "alice").
casado("neville", "hannah_abbot").

esposos(X, Y) :- casado(X, Y).
esposos(X, Y) :- casado(Y, X).

hermano_a(X, Y) :- progenitor(P, X), progenitor(P, Y), X \= Y.

yerno(Ego, Persona) :-
    progenitor(Ego, Hijo),
    esposos(Hijo, Persona),
    hombre(Persona).

bisnieto_a(Ego, Persona) :-
    progenitor(Ego, H),
    progenitor(H, N),
    progenitor(N, Persona).

sobrino_a_nieto(Ego, Persona) :-
    hermano_a(Ego, H),
    progenitor(H, X),
    progenitor(X, Persona).

abuelo_a(Ego, Persona) :-
    progenitor(P, Ego),
    progenitor(Persona, P).

bisabuelo_a(Ego, Persona) :-
    progenitor(P, Ego),
    progenitor(GP, P),
    progenitor(Persona, GP).

tio_bisabuelo_a(Ego, Persona) :-
    bisabuelo_a(Ego, BA),
    hermano_a(BA, Persona).


% ##R002##
% ##20##
%
% Del arbol familiar anterior, implemente el siguiente predicado: (20pts)
% descendiente(EGO,PERSONA2)
% Verifica si el EGO es descendiente de la persona1

descendiente(Ego, Persona) :- progenitor(Persona, Ego).
descendiente(Ego, Persona) :- progenitor(Persona, X), descendiente(Ego, X).


% ##R003##
% ##20##
%
% Del arbol familiar anterior, implemente el siguiente predicado: (40pts)
% descendientes(EGO,ListaDESCENDIENTES)
% Verifica obtiene todos los descendientes del EGO
%
% Para realizar esto es necesario usar el predicado findall

descendientes(Ego, ListaDescendientes) :-
    findall(X, descendiente(X, Ego), ListaDescendientes).


% ##R004##
% ##10##
%
% Dada la siguiente secuencia matematica
% 7, 17, 37, 77, 157, 317
% Encuentre la funcion matematica recursiva
% e implementela en prolog
%
% seq0(N,R).
% seq0(0,R).  #R = 7
% seq0(1,R).  #R = 17
% seq0(2,R).  #R = 37

seq0(0, 7).
seq0(N, R) :-
    N > 0,
    N1 is N - 1,
    seq0(N1, R1),
    R is 2*R1 + 3.


% ##R005##
% ##35##
%
% Recorrido en un grafo circular
% Defina una funcion recursiva que imprima todos
% los elementos de un grafo circular
%
% A -> B -> C -> D -> E
% ^                   v
% J -> I -> H -> G -> F
%
% imp_graf_cir(Inicio,Limite).
% imp_graf_cir("A","E").  -> A B C D E
% imp_graf_cir("A","G").  -> A B C D E F G
% imp_graf_cir("A","J").  -> A B C D E F G H I J

grafo("A", "B").
grafo("B", "C").
grafo("C", "D").
grafo("D", "E").
grafo("E", "F").
grafo("F", "G").
grafo("G", "H").
grafo("H", "I").
grafo("I", "J").
grafo("J", "A").

imp_graf_cir(Limite, Limite) :- writeln(Limite).
imp_graf_cir(Inicio, Limite) :-
    Inicio \= Limite,
    writeln(Inicio),
    grafo(Inicio, Siguiente),
    imp_graf_cir(Siguiente, Limite).


% ##R006##
% ##15##
%
% Bada Boom!!! Parte 1
% define un predicado que dado un numero entero te devuelva un
% resultado segun las siguientes condiciones:
%   1) Si es multiplo de 3 coloque la cadena "Bada"
%   2) Si es multiplo de 5 coloque la cadena "Boom!!"
%   3) Si es multiplo de 3 y 5 coloque "Bada Boom!!"
%   4) El mismo numero si no cae en los casos anteriores
%
% badaboom(N,R)
% badaboom(15,R).  R = "Bada Boom!!"
% badaboom(10,R).  R = "Boom!!"
% badaboom(6,R).   R = "Bada"

badaboom(N, "Bada Boom!!") :- 0 is N mod 3, 0 is N mod 5.
badaboom(N, "Bada")        :- 0 is N mod 3, N mod 5 =\= 0.
badaboom(N, "Boom!!")      :- N mod 3 =\= 0, 0 is N mod 5.
badaboom(N, N)             :- N mod 3 =\= 0, N mod 5 =\= 0.


% ##R007##
% ##15##
%
% Bada Boom!!! Parte 2
% Define un predicado retorne una lista con los numeros del 1 hasta N
% aplicando el predicado Badaboom
%
% N = 100
% lista_badaboom(100,L)
% L = [1,2,"Bada",4,"Boom!!","Bada",7,8,"Bada","Boom!!",11,"Bada",13,14,"Bada Boom!!"...

lista_badaboom(N, L) :- lista_badaboom(1, N, L).

lista_badaboom(I, N, []) :- I > N.
lista_badaboom(I, N, [R|T]) :-
    I =< N,
    badaboom(I, R),
    I1 is I + 1,
    lista_badaboom(I1, N, T).


% ##R008##
% ##20##
%
% Mapa del tesoro
% Un pirata ha escondido un tesoro en una isla. Para saber su ubicacion
% hizo un mapa que describe cuantos pasos caminar desde un punto conocido.
%
% A = arriba     V = abajo     > = derecha     < = izquierda
%
% arriba    ==> incrementa Y
% abajo     ==> decrementa Y
% derecha   ==> incrementa X
% izquierda ==> decrementa X
%
% pirata([F|C],PX,PY,RX,RY).
% pirata(["A","A","A","<","V","V"],0,0,RX,RY).   RX = -1, RY = 1
% pirata(["A","A","A","<","V","V"],5,5,RX,RY).   RX = 4,  RY = 6
% pirata(["A","A","A","<","V","V"],0,-2,RX,RY).  RX = -1, RY = -1

pirata([], PX, PY, PX, PY).
pirata(["A"|C], PX, PY, RX, RY) :- PY1 is PY + 1, pirata(C, PX, PY1, RX, RY).
pirata(["V"|C], PX, PY, RX, RY) :- PY1 is PY - 1, pirata(C, PX, PY1, RX, RY).
pirata([">"|C], PX, PY, RX, RY) :- PX1 is PX + 1, pirata(C, PX1, PY, RX, RY).
pirata(["<"|C], PX, PY, RX, RY) :- PX1 is PX - 1, pirata(C, PX1, PY, RX, RY).


% ##R009##
% ##10##
%
% Combinar Listas
% Una funcion toma dos listas L1 y L2, las une en una sola
% combinando primer elemento de L1 con el primer elemento de L2.
% Si una de las dos listas se agota simplemente une el resto de la lista.
%
% combina_listas([F|C],[G|D],R).
% combina_listas([1,2,3],["a","b","c"],R).   R = [1,"a",2,"b",3,"c"]
% combina_listas([1],["a","b","c"],R).       R = [1,"a","b","c"]
% combina_listas([1,2,3],["a"],R).           R = [1,"a",2,3]

combina_listas([], L, L).
combina_listas(L, [], L).
combina_listas([X|Xs], [Y|Ys], [X, Y | R]) :- combina_listas(Xs, Ys, R).

/* R001 */

listatom_liststring([A],[C]) :- atom_string(A,C).
listatom_liststring([A|RA],[C|LCC]) :-
    listatom_liststring(RA,LCC),
    atom_string(A,C).

string_to_liststring(Cadena,LCadenas) :-
    string_chars(Cadena,LAtomos),
    listatom_liststring(LAtomos,LCadenas).

numero19("1").
numero19("2").
numero19("3").
numero19("4").
numero19("5").
numero19("6").
numero19("7").
numero19("8").
numero19("9").

validarlistaNumero([P]) :- is_digit(P).
validarlistaNumero([P|R]) :- is_digit(P), validarlistaNumero(R).

validarEntero(["0"]).
validarEntero([P]) :- numero19(P).
validarEntero([P|R]) :- numero19(P), validarlistaNumero(R).

integer_s(Cadena) :-
    string_to_liststring(Cadena,L),
    validarEntero(L).


/* R002 */

dh("A").
dh("B").
dh("C").
dh("D").
dh("E").
dh("F").
dh("a").
dh("b").
dh("c").
dh("d").
dh("e").
dh("f").
dh(N) :- is_digit(N).

escape("\"").
escape("\\").
escape("/").
escape("b").
escape("f").
escape("n").
escape("r").
escape("t").
escape(Cadena) :-
    string_to_liststring(Cadena,["u",D1,D2,D3,D4]),
    dh(D1), dh(D2), dh(D3), dh(D4).

/* R003 */

letraE("E").
letraE("e").

opm("+").
opm("-").

validarlistaNumero([P]) :- is_digit(P).
validarlistaNumero([P|R]) :- is_digit(P), validarlistaNumero(R).

validarExponente([S|R]) :- opm(S), validarlistaNumero(R).
validarExponente(R) :- validarlistaNumero(R).

exponent("").
exponent("E").
exponent("e").
exponent(Cadena) :-
    string_to_liststring(Cadena,[E|R]),
    letraE(E),
    validarExponente(R).

/* R004 */

validarlistaNumero([P]) :- is_digit(P).
validarlistaNumero([P|R]) :- is_digit(P), validarlistaNumero(R).

fraction("").
fraction(Cadena) :-
    string_to_liststring(Cadena,["."|R]),
    validarlistaNumero(R).

/* R005 */

letra("A").
letra("B").
letra("C").
letra("D").
letra("E").
letra("F").
letra("G").
letra("H").
letra("I"). 
letra("J"). 
letra("K"). 
letra("L"). 
letra("M").
letra("N").
letra("Ñ"). 
letra("O"). 
letra("P"). 
letra("Q"). 
letra("R"). 
letra("S"). 
letra("T").
letra("U"). 
letra("V"). 
letra("W"). 
letra("X"). 
letra("Y"). 
letra("Z").
letra("a").
letra("b"). 
letra("c"). 
letra("d"). 
letra("e"). 
letra("f"). 
letra("g").
letra("h"). 
letra("i"). 
letra("j"). 
letra("k"). 
letra("l"). 
letra("m"). 
letra("n").
letra("ñ"). 
letra("o"). 
letra("p"). 
letra("q"). 
letra("r"). 
letra("s"). 
letra("t").
letra("u"). 
letra("v"). 
letra("w"). 
letra("x"). 
letra("y"). 
letra("z").

caracter(C) :- letra(C).
caracter(C) :- is_digit(C).

validarlistaCaracter([P]) :- caracter(P).
validarlistaCaracter([P|R]) :- caracter(P), validarlistaCaracter(R).

cadena(Cadena) :-
    string_to_liststring(Cadena,L),
    validarlistaCaracter(L).

validarlistaCadena([P]) :- cadena(P).
validarlistaCadena([P|R]) :- cadena(P), validarlistaCadena(R).

cadenas(Cadena) :-
    split_string(Cadena," ","",L),
    validarlistaCadena(L).

/* R006 */

validarlistaNumero([P]) :- is_digit(P).
validarlistaNumero([P|R]) :- is_digit(P), validarlistaNumero(R).

entero(Cadena) :-
    string_to_liststring(Cadena,L),
    validarlistaNumero(L).

validarlistaEntero([P]) :- entero(P).
validarlistaEntero([P|R]) :- entero(P), validarlistaEntero(R).

enteros(Cadena) :-
    split_string(Cadena," ","",L),
    validarlistaEntero(L).

/* R008 */

validarlistaNumero([P]) :- is_digit(P).
validarlistaNumero([P|R]) :- is_digit(P), validarlistaNumero(R).

entero(Cadena) :-
    string_to_liststring(Cadena,L),
    validarlistaNumero(L).

flotante(Cadena) :-
    split_string(Cadena,".","",[A,B]),
    entero(A),
    entero(B).

validarlistaFlotante([P]) :- flotante(P).
validarlistaFlotante([P|R]) :- flotante(P), validarlistaFlotante(R).

flotantes(Cadena) :-
    split_string(Cadena," ","",L),
    validarlistaFlotante(L).

/* R009 */

enteroSigno(Cadena) :- entero(Cadena).
enteroSigno(Cadena) :-
    string_to_liststring(Cadena,["-"|R]),
    validarlistaNumero(R).
flotanteSigno(Cadena) :-
    split_string(Cadena,".","",[A,B]),
    enteroSigno(A),
    entero(B).
validarCuerpoS(["</datas>"]).
validarCuerpoS([P|R]) :- cadena(P), validarCuerpoS(R).
validarCuerpoI(["</datai>"]).
validarCuerpoI([P|R]) :- entero(P), validarCuerpoI(R).
validarCuerpoF(["</dataf>"]).
validarCuerpoF([P|R]) :- flotanteSigno(P), validarCuerpoF(R).
sen_data(Cadena) :-
    split_string(Cadena," ","",["<datas>"|R]),
    validarCuerpoS(R).
sen_data(Cadena) :-
    split_string(Cadena," ","",["<datai>"|R]),
    validarCuerpoI(R).
sen_data(Cadena) :-
    split_string(Cadena," ","",["<dataf>"|R]),
    validarCuerpoF(R).

/* R012 */

inicioVar(C) :- letra(C).
inicioVar("_").
caracterVar(C) :- letra(C).
caracterVar(C) :- is_digit(C).
caracterVar("_").
validarlistaVar([]).
validarlistaVar([P|R]) :- caracterVar(P), validarlistaVar(R).
php_var(Cadena) :-
    string_to_liststring(Cadena,["$",P|R]),
    inicioVar(P),
    validarlistaVar(R).

/* R013 */

dh("A"). 
dh("B"). 
dh("C"). 
dh("D"). 
dh("E"). 
dh("F").
dh("a"). 
dh("b"). 
dh("c"). 
dh("d"). 
dh("e"). 
dh("f").
dh(N) :- is_digit(N).
byteHex(Cadena) :-
    string_to_liststring(Cadena,[D1,D2]),
    dh(D1), dh(D2).
mac_ad(Cadena) :-
    split_string(Cadena,":","",[A,B,C,D,E,F]),
    byteHex(A), byteHex(B), byteHex(C),
    byteHex(D), byteHex(E), byteHex(F).
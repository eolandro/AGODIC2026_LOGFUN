:- encoding(utf8).

listatom_liststring([], []).
listatom_liststring([A|RA], [C|LCC]) :-
    atom_string(A, C),
    listatom_liststring(RA, LCC).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena, LAtomos),
    listatom_liststring(LAtomos, LCadenas).

onenine("1"). onenine("2"). onenine("3").
onenine("4"). onenine("5"). onenine("6").
onenine("7"). onenine("8"). onenine("9").

digit("0").
digit(D) :- onenine(D).

digits([D]) :- digit(D).
digits([D|R]) :- digit(D), digits(R).

hex("A"). hex("B"). hex("C"). hex("D"). hex("E"). hex("F").
hex("a"). hex("b"). hex("c"). hex("d"). hex("e"). hex("f").
hex(H) :- digit(H).

letra(C) :-
    sub_string("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz",
               _, 1, _, C).

% R001

entero_sin_signo([D]) :- digit(D).
entero_sin_signo([D|R]) :- onenine(D), digits(R).

integer_l(L) :- entero_sin_signo(L).
integer_l(["-"|R]) :- entero_sin_signo(R).

integer_s(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    integer_l(L).

% R002

escape_simple("\"").
escape_simple("\\").
escape_simple("/").
escape_simple("b").
escape_simple("f").
escape_simple("n").
escape_simple("r").
escape_simple("t").

escape_l([E]) :- escape_simple(E).
escape_l(["u", H1, H2, H3, H4]) :- hex(H1), hex(H2), hex(H3), hex(H4).

escape(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    escape_l(L).

% R003

e("E").
e("e").

sign("+").
sign("-").

resto_exp([]).
resto_exp(D) :- digits(D).
resto_exp([S|D]) :- sign(S), digits(D).

exponent_l([]).
exponent_l([E|R]) :- e(E), resto_exp(R).

exponent(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    exponent_l(L).

% R004

fraction_l([]).
fraction_l(["."|D]) :- digits(D).

fraction(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    fraction_l(L).

% R005

caracter(C) :- letra(C).
caracter("Ñ").
caracter("ñ").
caracter(C) :- digit(C).

cadenas_l([C]) :- caracter(C).
cadenas_l([C|R]) :- caracter(C), cadenas_l(R).
cadenas_l([C, " "|R]) :- caracter(C), cadenas_l(R).

cadenas(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    cadenas_l(L).

% R006

% R007

enteros_l([D]) :- digit(D).
enteros_l([D|R]) :- digit(D), enteros_l(R).
enteros_l([D, " "|R]) :- digit(D), enteros_l(R).

enteros(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    enteros_l(L).

% R008

flotantes_l([D|R]) :- digit(D), parte_entera(R).

parte_entera([D|R]) :- digit(D), parte_entera(R).
parte_entera(["."|R]) :- parte_decimal(R).

parte_decimal([D]) :- digit(D).
parte_decimal([D|R]) :- digit(D), parte_decimal(R).
parte_decimal([D, " "|R]) :- digit(D), flotantes_l(R).

flotantes(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    flotantes_l(L).

% R012

extendido(C) :- string_code(1, C, Codigo), Codigo >= 128.

primero(C) :- letra(C).
primero("_").
primero(C) :- extendido(C).

siguiente(C) :- primero(C).
siguiente(C) :- digit(C).

resto([]).
resto([C|R]) :- siguiente(C), resto(R).

php_var_l(["$", P|R]) :- primero(P), resto(R).

php_var(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    php_var_l(L).

% R013

grupos(1, [A, B]) :- hex(A), hex(B).
grupos(N, [A, B, ":"|R]) :-
    N > 1,
    hex(A), hex(B),
    N1 is N - 1,
    grupos(N1, R).

mac_ad(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    grupos(6, L).
##R001##
##20##
"""
JSON (JavaScript Object Notation) es un formato 
ligero de intercambio de datos. 
Leerlo y escribirlo es simple para humanos, 
mientras que para las máquinas es simple interpretarlo 
y generarlo. 

Su especificacion se encuentra aqui.
https://www.json.org/json-es.html



Realice un predicado que valide una sentencia de 'Integer'

% integer_s("1").
% true
% integer_s("10").
% true
% integer_s("-1").
% true
"""
:- discontiguous sen_data/1.

listatom_liststring([],[]).
listatom_liststring([A|RA],[C|LCC]) :-
    listatom_liststring(RA,LCC),
    atom_string(A,C).

string_to_liststring(Cadena,LCadenas) :-
    string_chars(Cadena,LAtomos),
    listatom_liststring(LAtomos,LCadenas).

numero19("1"). numero19("2"). numero19("3").
numero19("4"). numero19("5"). numero19("6").
numero19("7"). numero19("8"). numero19("9").

digito("0").
digito(D) :- numero19(D).

digitos([D]) :- digito(D).
digitos([D|R]) :- digito(D), digitos(R).

hex(D) :- digito(D).
hex(D) :- member(D, ["A","B","C","D","E","F","a","b","c","d","e","f"]).

hexs([H]) :- hex(H).
hexs([H|R]) :- hex(H), hexs(R).

integer_l([D]) :- digito(D).
integer_l([P|R]) :- numero19(P), digitos(R).
integer_l(["-"|R]) :- integer_l(R), R \= ["-"|_].

integer_s(Cadena) :-
    string_to_liststring(Cadena, L),
    integer_l(L).

##R002##
##10##
"""
Realice un predicado que valide el no terminal 'Escape'
Segun la especificacion de json. 10 pts

% escape("\"").
% true
% escape("n").
% true
% escape("b").
% true
% escape("u0000").
% true
"""
escape_l([C]) :- member(C, ["\"","\\","/","b","f","n","r","t"]).
escape_l(["u",H1,H2,H3,H4]) :- hex(H1), hex(H2), hex(H3), hex(H4).

escape(Cadena) :-
    string_to_liststring(Cadena, L),
    escape_l(L).

##R003##
##10##
"""
Realice un predicado que valide el no terminal 'exponent'

% exponent("").
% true
% exponent("E").
% true
% exponent("e").
% true
"""
e_letra("E").
e_letra("e").

signo([]).
signo(["+"]).
signo(["-"]).

exponent_l([]).
exponent_l([E]) :- e_letra(E).
exponent_l([E|R]) :- e_letra(E), append(S, Ds, R), signo(S), digitos(Ds).

exponent(Cadena) :-
    string_to_liststring(Cadena, L),
    exponent_l(L).

##R004##
##10##
"""
Realice un predicado que valide el no terminal 'Fraction'

% fraction("").
% true
% fraction(".00").
% true
% fraction(".1416").
% true
"""
fraction_l([]).
fraction_l(["."|R]) :- digitos(R).

fraction(Cadena) :-
    string_to_liststring(Cadena, L),
    fraction_l(L).

##R005##
##10##
"""
Para un software alguien ha definido su propio
lenguaje de marcas para la configuración.

Si bien fue definido en SGML, a continuacion se presenta la
gramatica de este tipo de documento

(Documento) ::= "<conf>" (DATA) "</conf>"
(DATA) ::= "<datas>" " " (Cadenas) " " "</datas>"
(DATA) ::= "<datai>" " " (Enteros) " " "</datai>"
(DATA) ::= "<dataf>" " " (Flotantes) " " "</dataf>"
(Cadenas) ::= (Cadena) 
(Cadenas) ::= (Cadena) " " (Cadenas)
(Enteros) ::= (Entero)
(Enteros) ::= (Entero) " " (Enteros)
(Flotantes) ::= (Flotante)
(Flotantes) ::= (Flotante) " " (Flotantes)
(Cadena) ::= "[A-Za-zÑñ0-9]+"
(Entero) ::= "[0-9]+"
(Flotante) ::= (Entero) "." (Entero)


Aqui un ejemplos:

<conf>
<datas> Leonardo Sistemas </datas>
<datai> 10 20 30 40 </datai>
<dataf> 2.54 2.0 -1.0 3.14 </dataf>
</conf>


% Defina un predicado capaz de validar el no terminal (Cadenas)
% Basandose en los ejemplos presentados
%
% cadenas("Leonardo Sistemas").
% true.
% cadenas("Hola Mundo").
% true.
% cadenas("10 20 30 40").
% true.
% cadenas("10 + * %").
% false.
"""
letra(C) :- string_code(1, C, X), X >= 0'A, X =< 0'Z.
letra(C) :- string_code(1, C, X), X >= 0'a, X =< 0'z.
letra("Ñ").
letra("ñ").

car_cadena(C) :- letra(C).
car_cadena(C) :- digito(C).

lista_cadena([C]) :- car_cadena(C).
lista_cadena([C|R]) :- car_cadena(C), lista_cadena(R).

cadena(S) :- string_to_liststring(S, L), lista_cadena(L).

todos(_, []).
todos(P, [X|R]) :- call(P, X), todos(P, R).

cadenas(S) :- split_string(S, " ", "", L), L \= [], todos(cadena, L).

##R006##
##10##
"""
% Defina un predicado capaz de validar el no terminal (Enteros)
% Basandose en los ejemplos presentados
%
% enteros("Leonardo Sistemas").
% false.
% enteros("Hola Mundo").
% false.
% enteros("10 20 30 40").
% true.
% enteros("10 + * %").
% false.
"""
entero(S) :- string_to_liststring(S, L), digitos(L).

##R007##
##10##
"""
% Defina un predicado capaz de validar el no terminal (Enteros)
% Basandose en los ejemplos presentados
% 40 puntos
% enteros("Leonardo Sistemas").
% false.
% enteros("Hola Mundo").
% false.
% enteros("10 20 30 40").
% true.
% enteros("10 + * %").
% false.
"""
enteros(S) :- split_string(S, " ", "", L), L \= [], todos(entero, L).

##R008##
##10##
"""
% Defina un predicado capaz de validar el no terminal (Flotantes)
% Basandose en los ejemplos presentados
%
% flotantes("Leonardo Sistemas").
% false.
% flotantes("Hola Mundo").
% false.
% flotantes("10 20 30 40").
% false.
% flotantes("10.0 1.1 2.3").
% true.
"""
flotante(S) :-
    string_to_liststring(S, L),
    flot_l(L).
flot_l(["-"|R]) :- flot_l2(R).
flot_l(L) :- flot_l2(L).
flot_l2(L) :- append(A, ["."|B], L), digitos(A), digitos(B).

flotantes(S) :- split_string(S, " ", "", L), L \= [], todos(flotante, L).

##R009##
##20##
"""
% Defina un predicado capaz de validar el no terminal (DATA)
% Basandose en los ejemplos presentados
%
% sen_data("<datas> Leonardo Sistemas </datas>").
% true.
% sen_data("<datai> 10 20 30 40 </datai>").
% true.
% sen_data("<dataf> 2.54 2.0 -1.0 3.14 </dataf>").
% true.
"""
etiqueta("<datas>", "</datas>", cadenas).
etiqueta("<datai>", "</datai>", enteros).
etiqueta("<dataf>", "</dataf>", flotantes).

data_ok(S) :-
    etiqueta(Abre, Cierra, P),
    string_concat(Abre, R1, S),
    string_concat(" ", R2, R1),
    string_concat(Medio, Cierra, R2),
    string_concat(Contenido, " ", Medio),
    call(P, Contenido).

sen_data(S) :- data_ok(S).

##R010##
##20##
"""
% Defina un predicado capaz de validar el no terminal (<conf>)
% Basandose en los ejemplos presentados
%
% sen_data("<conf><datas> Leonardo Sistemas </datas></conf>").
% true.
% sen_data("<conf><datai> 10 20 30 40 </datai></conf>").
% true.
% sen_data("<conf><dataf> 2.54 2.0 -1.0 3.14 </dataf><datai> 10 20 30 40 </datai></conf>").
% true.
"""
varias_data(S) :- data_ok(S).
varias_data(S) :-
    string_concat(Una, Resto, S),
    Una \== "", Resto \== "",
    data_ok(Una),
    varias_data(Resto).

sen_data(S) :-
    string_concat("<conf>", R1, S),
    string_concat(Medio, "</conf>", R1),
    varias_data(Medio).

####################################################################
##R011##
##40##
"""

Defina un predicado capaz de validar una direccion ipV6
sin comprimir
https://es.wikipedia.org/wiki/IPv6#Notaci%C3%B3n_para_las_direcciones_IPv6
40 pts

ipv6("2001:0db8:85a3:08d3:1319:8a2e:0370:7334")
true.
ipv6("2001:0DB8:0000:0000:0000:0000:1428:57ab")
true.
ipv6("2001:db8:aaaa:bbbb:cccc:dddd:eeee:0001")
true.
"""
grupo_hex(G) :-
    string_to_liststring(G, L),
    length(L, N), N >= 1, N =< 4,
    hexs(L).

ipv6(S) :-
    split_string(S, ":", "", L),
    length(L, 8),
    todos(grupo_hex, L).

##R012##
##20##
"""
Realice un predicado que permita validar una variable en PHP
https://www.php.net/manual/en/language.variables.basics.php
20 pts

php_var("$hola").
true.
php_var("$_h").
true.
php_var("$h111").
true.
"""
php_ini(C) :- letra(C).
php_ini("_").
php_resto(C) :- php_ini(C).
php_resto(C) :- digito(C).

php_var(S) :-
    string_to_liststring(S, ["$", P | R]),
    php_ini(P),
    todos(php_resto, R).

##R013##
##20##
"""
Realice un predicado que valide una direccion mac
20 pts

mac_ad("08:9e:01:6f:2e:41").
true
mac_ad("ff:ff:01:6f:2e:41").
true
mac_ad("00:00:00:00:00:00").
true
"""
par_hex(G) :- string_to_liststring(G, [A,B]), hex(A), hex(B).

mac_ad(S) :-
    split_string(S, ":", "", L),
    length(L, 6),
    todos(par_hex, L).


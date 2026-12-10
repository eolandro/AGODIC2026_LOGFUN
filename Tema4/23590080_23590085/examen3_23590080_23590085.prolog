% Guillermo Daniel Lopez Garcia
% Leonardo Emmanuel Buendia Ramos


/* R001
* 20
* Realice un predicado que valide una sentencia de 'Integer'
*/

listatom_liststring([A],[C]) :- atom_string(A,C).
listatom_liststring([A|RA], [ C | LCC]) :-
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

digitos_json([P]) :- is_digit(P).
digitos_json([P|R]) :- numero19(P), validarlistaNumero(R).

integer_lista(["-"|R]) :- digitos_json(R).
integer_lista([P|R]) :- P \== "-", digitos_json([P|R]).

integer_s(Cadena) :-
    string_to_liststring(Cadena,Lista),
    integer_lista(Lista).


% integer_s("1").
% true
% integer_s("10").
% true
% integer_s("-1").
% true


/* R002
* 10 
* Realice un predicado que valide el no terminal 'Escape'
* Segun la especificacion de json. 10 pts
*/

escape_simple("\"").
escape_simple("\\").
escape_simple("/").
escape_simple("b").
escape_simple("f").
escape_simple("n").
escape_simple("r").
escape_simple("t").

hex("a").
hex("b").
hex("c").
hex("d").
hex("e").
hex("f").
hex(H) :- is_digit(H).

escape(Cadena) :- escape_simple(Cadena).
escape(Cadena) :-
    string_to_liststring(Cadena,["u",A,B,C,D]),
    hex(A),hex(B),hex(C),hex(D).

% escape("\"").
% true
% escape("n").
% true
% escape("b").
% true
% escape("u0000").
% true



/* R003
* 10 
* Realice un predicado que valide el no terminal 'exponent'
*/

letra_e("E").
letra_e("e").

opm("+").
opm("-").

cadena_exponent([]).
cadena_exponent([O|C]) :- opm(O), validarlistaNumero(C).
cadena_exponent([O|C]) :- O \== "+", O \== "-", validarlistaNumero([O|C]).


exponent("").
exponent(Cadena) :- 
    string_to_liststring(Cadena,[E|C]),
    letra_e(E),
    cadena_exponent(C).

% exponent("").
% true
% exponent("E").
% true
% exponent("e").
% true



/*R004
* 10
* Realice un predicado que valide el no terminal 'Fraction'
*/

fraction("").
fraction(Cadena) :- 
    string_to_liststring(Cadena,["."|R]),
    validarlistaNumero(R).


/* R005
* 10
* Defina un predicado capaz de validar el no terminal (Cadenas)
* Basandose en los ejemplos presentados
*/

% (Cadena) ::= "[A-Za-zÑñ0-9]+"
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

caracter_cadena(C) :- letra(C).
caracter_cadena(C) :- is_digit(C).

% Revisamos que los caracteres sean validos
validarListaCaracteres([P]) :- caracter_cadena(P).
validarListaCaracteres([P|R]) :- caracter_cadena(P), validarListaCaracteres(R).

% (Cadena) ::= "[A-Za-zÑñ0-9]+"
cadena(Cadena) :-
    string_to_liststring(Cadena,Lista),
    validarListaCaracteres(Lista).

lista_cadenas([C]) :- cadena(C).
lista_cadenas([C|R]) :- cadena(C), lista_cadenas(R).

cadenas(Cadena) :-
    split_string(Cadena," ","",Lista),
    lista_cadenas(Lista).

% cadenas("Leonardo Sistemas").
% true.
% cadenas("Hola Mundo").
% true.
% cadenas("10 20 30 40").
% true.
% cadenas("10 + * %").
% false.


/*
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
*/

validarlistaEnteros([P]) :- is_digit(P).

validarlistaEnteros([P|R]) :-
	is_digit(P),
	validarlistaEnteros(R).

validarlistaEnteros([" ",P|R]) :-
	is_digit(P),
	validarlistaEnteros([P|R]).

enteros(Cadena) :-
	string_to_liststring(Cadena,[P|R]),
	is_digit(P),
	validarlistaEnteros([P|R]).


/*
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
*/
validarlistaFlotantes([P]) :- is_digit(P).

validarlistaFlotantes([P|R]) :-
	is_digit(P),
	validarlistaFlotantes(R).

validarlistaFlotantes([P," "|R]) :-
	is_digit(P),
	validarInicioFlotante(R).

validarFlotante([P,"."|R]) :-
	is_digit(P),
	validarlistaFlotantes(R).

validarFlotante([P|R]) :-
	is_digit(P),
	validarFlotante(R).

flotantes(Cadena) :-
	string_to_liststring(Cadena,[P|R]),
	validarFlotante([P|R]).


/*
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
*/
contenidoData([P," "|R],R,[P]).

contenidoData([P|R],C,[P|L]) :-
	contenidoData(R,C,L).

sen_data(Cadena) :-
	string_to_liststring(Cadena,["<","d","a","t","a","s",">"," "|R]),
	contenidoData(R,["<","/","d","a","t","a","s",">"],_).

sen_data(Cadena) :-
	string_to_liststring(Cadena,["<","d","a","t","a","i",">"," "|R]),
	contenidoData(R,["<","/","d","a","t","a","i",">"],[P|L]),
	is_digit(P),
	validarlistaEnteros([P|L]).

sen_data(Cadena) :-
	string_to_liststring(Cadena,["<","d","a","t","a","f",">"," "|R]),
	contenidoData(R,["<","/","d","a","t","a","f",">"],L),
	validarInicioFlotante(L).

validarInicioFlotante(["-"|R]) :-
	validarFlotante(R).

validarInicioFlotante([P|R]) :-
	validarFlotante([P|R]).


/*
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
*/



/*
##R011##
##40##
"""

Defina un predicado capaz de validar una direccion ipV6
sin comprimir
https://es.wikipedia.org/wiki/IPv6#Notaci%C3%B3n_para_las_direcciones_IPv6
40 pts

ipv6("2001:0db8:85a3:08d3:1319:8a2e:0370:7334").
true.
ipv6("2001:0DB8:0000:0000:0000:0000:1428:57ab").
true.
ipv6("2001:db8:aaaa:bbbb:cccc:dddd:eeee:0001").
true.
"""
*/

numeroHexadecimal(P) :- is_digit(P).
numeroHexadecimal("a").
numeroHexadecimal("b").
numeroHexadecimal("c").
numeroHexadecimal("d").
numeroHexadecimal("e").
numeroHexadecimal("f").
numeroHexadecimal("A").
numeroHexadecimal("B").
numeroHexadecimal("C").
numeroHexadecimal("D").
numeroHexadecimal("E").
numeroHexadecimal("F").

validarBloqueIPv6([A|R],R) :-
	numeroHexadecimal(A).

validarBloqueIPv6([A,B|R],R) :-
	numeroHexadecimal(A),
	numeroHexadecimal(B).

validarBloqueIPv6([A,B,C|R],R) :-
	numeroHexadecimal(A),
	numeroHexadecimal(B),
	numeroHexadecimal(C).

validarBloqueIPv6([A,B,C,D|R],R) :-
	numeroHexadecimal(A),
	numeroHexadecimal(B),
	numeroHexadecimal(C),
	numeroHexadecimal(D).

ipv6(Cadena) :-
	string_to_liststring(Cadena,L),
	validarBloqueIPv6(L,[":"|A]),
	validarBloqueIPv6(A,[":"|B]),
	validarBloqueIPv6(B,[":"|C]),
	validarBloqueIPv6(C,[":"|D]),
	validarBloqueIPv6(D,[":"|E]),
	validarBloqueIPv6(E,[":"|F]),
	validarBloqueIPv6(F,[":"|G]),
	validarBloqueIPv6(G,[]).

/*
* ##R012##
* ##20##
* """
* Realice un predicado que permita validar una variable en PHP
* https://www.php.net/manual/en/language.variables.basics.php
* 20 pts
*
* php_var("$hola").
* true.
* php_var("$_h").
* true.
* php_var("$h111").
* true.
* """
*/

letra("_").

caracterPHP(P) :- letra(P).
caracterPHP(P) :- is_digit(P).

validarVariablePHP([]).

validarVariablePHP([P|R]) :-
  caracterPHP(P),
  validarVariablePHP(R).

php_var(Cadena) :-
  string_to_liststring(Cadena,["$",P|R]),
  letra(P),
  validarVariablePHP(R).

/*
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
*/

numeroMac(P) :- is_digit(P).
numeroMac("a").
numeroMac("b").
numeroMac("c").
numeroMac("d").
numeroMac("e").
numeroMac("f").

validarBloqueMac([A,B|R],R) :-
	numeroMac(A),
	numeroMac(B).

mac_ad(Cadena) :-
	string_to_liststring(Cadena,L),
	validarBloqueMac(L,[":"|A]),
	validarBloqueMac(A,[":"|B]),
	validarBloqueMac(B,[":"|C]),
	validarBloqueMac(C,[":"|D]),
	validarBloqueMac(D,[":"|E]),
	validarBloqueMac(E,[]).


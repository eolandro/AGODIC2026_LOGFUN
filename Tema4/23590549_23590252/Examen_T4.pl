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

digito("0").
digito(N) :- numero19(N).

validarlistaNumero([P]) :- digito(P).
validarlistaNumero([P|R]) :- digito(P), validarlistaNumero(R).

integer_lista([D]) :- digito(D).
integer_lista([P|R]) :- numero19(P), validarlistaNumero(R).
integer_lista(["-",D]) :- digito(D).
integer_lista(["-",P|R]) :- numero19(P), validarlistaNumero(R).

integer_s(Cadena) :-
    string_to_liststring(Cadena,Lista),
    integer_lista(Lista).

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
/* <dh> ::= [0-9] | [A-F] | [a-f] */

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
dh(N) :- digito(N).

escape("\"").
escape("\\").
escape("/").
escape("b").
escape("f").
escape("n").
escape("r").
escape("t").
escape(Cadena) :-
    string_to_liststring(Cadena,["u",H1,H2,H3,H4]),
    dh(H1), dh(H2), dh(H3), dh(H4).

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
signo_digitos(["+"|R]) :- validarlistaNumero(R).
signo_digitos(["-"|R]) :- validarlistaNumero(R).
signo_digitos(R) :- validarlistaNumero(R).

exponent("").
exponent("E").
exponent("e").
exponent(Cadena) :-
    string_to_liststring(Cadena,["E"|R]),
    signo_digitos(R).
exponent(Cadena) :-
    string_to_liststring(Cadena,["e"|R]),
    signo_digitos(R).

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
fraction("").
fraction(Cadena) :-
    string_to_liststring(Cadena,["."|R]),
    validarlistaNumero(R).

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
letra_min("a").
letra_min("b").
letra_min("c").
letra_min("d").
letra_min("e").
letra_min("f").
letra_min("g").
letra_min("h").
letra_min("i").
letra_min("j").
letra_min("k").
letra_min("l").
letra_min("m").
letra_min("n").
letra_min("ñ").
letra_min("o").
letra_min("p").
letra_min("q").
letra_min("r").
letra_min("s").
letra_min("t").
letra_min("u").
letra_min("v").
letra_min("w").
letra_min("x").
letra_min("y").
letra_min("z").

letra_may("A").
letra_may("B").
letra_may("C").
letra_may("D").
letra_may("E").
letra_may("F").
letra_may("G").
letra_may("H").
letra_may("I").
letra_may("J").
letra_may("K").
letra_may("L").
letra_may("M").
letra_may("N").
letra_may("Ñ").
letra_may("O").
letra_may("P").
letra_may("Q").
letra_may("R").
letra_may("S").
letra_may("T").
letra_may("U").
letra_may("V").
letra_may("W").
letra_may("X").
letra_may("Y").
letra_may("Z").

alfanum(C) :- letra_min(C).
alfanum(C) :- letra_may(C).
alfanum(C) :- digito(C).

validarlistaAlfanum([P]) :- alfanum(P).
validarlistaAlfanum([P|R]) :- alfanum(P), validarlistaAlfanum(R).

una_cadena(Palabra) :-
    string_to_liststring(Palabra,Lista),
    validarlistaAlfanum(Lista).

validarlistaCadenas([P]) :- una_cadena(P).
validarlistaCadenas([P|R]) :- una_cadena(P), validarlistaCadenas(R).

cadenas(Cadena) :-
    split_string(Cadena," ","",Lista),
    validarlistaCadenas(Lista).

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
cadenas_l(L) :- validarlistaAlfanum(L).
cadenas_l(L) :-
    append(P,[" "|R],L),
    validarlistaAlfanum(P),
    cadenas_l(R).

enteros_l(L) :- validarlistaNumero(L).
enteros_l(L) :-
    append(P,[" "|R],L),
    validarlistaNumero(P),
    enteros_l(R).

entero_signo_l(L) :- validarlistaNumero(L).
entero_signo_l(["-"|R]) :- validarlistaNumero(R).

un_flotante_l(L) :-
    append(Ent,["."|Dec],L),
    entero_signo_l(Ent),
    validarlistaNumero(Dec).

flotantes_l(L) :- un_flotante_l(L).
flotantes_l(L) :-
    append(P,[" "|R],L),
    un_flotante_l(P),
    flotantes_l(R).

bloque_data_l(L) :-
    string_to_liststring("<datas> ",Ini),
    string_to_liststring(" </datas>",Fin),
    append(Ini,SinIni,L),
    append(Contenido,Fin,SinIni),
    cadenas_l(Contenido).
bloque_data_l(L) :-
    string_to_liststring("<datai> ",Ini),
    string_to_liststring(" </datai>",Fin),
    append(Ini,SinIni,L),
    append(Contenido,Fin,SinIni),
    enteros_l(Contenido).
bloque_data_l(L) :-
    string_to_liststring("<dataf> ",Ini),
    string_to_liststring(" </dataf>",Fin),
    append(Ini,SinIni,L),
    append(Contenido,Fin,SinIni),
    flotantes_l(Contenido).

sen_data(Cadena) :-
    string_to_liststring(Cadena,L),
    bloque_data_l(L).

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
sen_data(Cadena) :-
    string_to_liststring(Cadena,L),
    string_to_liststring("<conf>",Ini),
    string_to_liststring("</conf>",Fin),
    append(Ini,SinIni,L),
    append(Contenido,Fin,SinIni),
    lista_data_l(Contenido).

lista_data_l(L) :- bloque_data_l(L).
lista_data_l(L) :-
    append(Primero,Resto,L),
    Primero \== [],
    Resto \== [],
    bloque_data_l(Primero),
    lista_data_l(Resto).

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
grupo_ipv6(Grupo) :-
    string_to_liststring(Grupo,[H1]),
    dh(H1).
grupo_ipv6(Grupo) :-
    string_to_liststring(Grupo,[H1,H2]),
    dh(H1), dh(H2).
grupo_ipv6(Grupo) :-
    string_to_liststring(Grupo,[H1,H2,H3]),
    dh(H1), dh(H2), dh(H3).
grupo_ipv6(Grupo) :-
    string_to_liststring(Grupo,[H1,H2,H3,H4]),
    dh(H1), dh(H2), dh(H3), dh(H4).

ipv6(Cadena) :-
    split_string(Cadena,":","",[G1,G2,G3,G4,G5,G6,G7,G8]),
    grupo_ipv6(G1), grupo_ipv6(G2), grupo_ipv6(G3), grupo_ipv6(G4),
    grupo_ipv6(G5), grupo_ipv6(G6), grupo_ipv6(G7), grupo_ipv6(G8).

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
inicio_php("_").
inicio_php(C) :- letra_min(C).
inicio_php(C) :- letra_may(C).

cuerpo_php(C) :- inicio_php(C).
cuerpo_php(C) :- digito(C).

resto_php([]).
resto_php([P|R]) :- cuerpo_php(P), resto_php(R).

php_var(Cadena) :-
    string_to_liststring(Cadena,["$",Primero|Resto]),
    inicio_php(Primero),
    resto_php(Resto).


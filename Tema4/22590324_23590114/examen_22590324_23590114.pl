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

listatom_liststring([], []).
listatom_liststring([A|RA], [C|LCC]) :-
    atom_string(A, C),
    listatom_liststring(RA, LCC).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena, LAtomos),
    listatom_liststring(LAtomos, LCadenas).

% onenine := "1" . "9"
onenine("1").
onenine("2").
onenine("3").
onenine("4").
onenine("5").
onenine("6").
onenine("7").
onenine("8").
onenine("9").

digit("0").
digit(D) :- onenine(D).


digits([D]) :- digit(D).
digits([D|R]) :- digit(D), digits(R).

entero_sin_signo([D]) :- digit(D).
entero_sin_signo([D|R]) :- onenine(D), digits(R).

integer_l(L) :- entero_sin_signo(L).
integer_l(["-"|R]) :- entero_sin_signo(R).

integer_s(Cadena) :-
    string(Cadena),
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

hex("A"). hex("B"). hex("C"). hex("D"). hex("E"). hex("F").
hex("a"). hex("b"). hex("c"). hex("d"). hex("e"). hex("f").
hex(H) :- digit(H).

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



"""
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

e("E").
e("e").


sign("+").
sign("-").


resto_exp([]).                           
resto_exp(D) :- digits(D).              
resto_exp([S|D]) :- sign(S), digits(D).


exponent_l([]).                          % ""
exponent_l([E|R]) :- e(E), resto_exp(R).


exponent(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    exponent_l(L).


"""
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


listatom_liststring([], []).
listatom_liststring([A|RA], [C|LCC]) :-
    atom_string(A, C),
    listatom_liststring(RA, LCC).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena, LAtomos),
    listatom_liststring(LAtomos, LCadenas).


onenine("1").
onenine("2").
onenine("3").
onenine("4").
onenine("5").
onenine("6").
onenine("7").
onenine("8").
onenine("9").

digit("0").
digit(D) :- onenine(D).

digits([D]) :- digit(D).
digits([D|R]) :- digit(D), digits(R).

fraction_l([]).                          % ""
fraction_l(["."|R]) :- digits(R).        % '.' <digits>

fraction(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    fraction_l(L).


"""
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

listatom_liststring([], []).
listatom_liststring([A|RA], [C|LCC]) :-
    atom_string(A, C),
    listatom_liststring(RA, LCC).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena, LAtomos),
    listatom_liststring(LAtomos, LCadenas).

caracter(C) :-
    sub_string("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzÑñ0123456789",
               _, 1, _, C).

cadenas_l([C]) :- caracter(C).                  % fin de la ultima (Cadena)
cadenas_l([C|R]) :- caracter(C), cadenas_l(R).  % la (Cadena) sigue
cadenas_l([C, " "|R]) :- caracter(C), cadenas_l(R).  % (Cadena) " " (Cadenas)

cadenas(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    cadenas_l(L).

"""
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
##R007##
##10##
"""
% Defina un predicado capaz de validar el no terminal (Enteros)
% Basandose en los ejemplos presentados
% enteros("Leonardo Sistemas").
% false.
% enteros("Hola Mundo").
% false.
% enteros("10 20 30 40").
% true.
% enteros("10 + * %").
% false.

listatom_liststring([], []).
listatom_liststring([A|RA], [C|LCC]) :-
    atom_string(A, C),
    listatom_liststring(RA, LCC).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena, LAtomos),
    listatom_liststring(LAtomos, LCadenas).

onenine("1").
onenine("2").
onenine("3").
onenine("4").
onenine("5").
onenine("6").
onenine("7").
onenine("8").
onenine("9").

digit("0").
digit(D) :- onenine(D).

digits([D]) :- digit(D).
digits([D|R]) :- digit(D), digits(R).

entero_sin_signo([D]) :- digit(D).
entero_sin_signo([D|R]) :- onenine(D), digits(R).

integer_l(L) :- entero_sin_signo(L).
integer_l(["-"|R]) :- entero_sin_signo(R).

% validador de elemento
entero(T) :- string_to_liststring(T, L), integer_l(L).

enteros_l([E]) :- entero(E).
enteros_l([E|R]) :- entero(E), enteros_l(R).

enteros(Cadena) :-
    string(Cadena),
    split_string(Cadena, " ", " ", Partes),
    enteros_l(Partes).

"""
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

listatom_liststring([], []).
listatom_liststring([A|RA], [C|LCC]) :-
    atom_string(A, C),
    listatom_liststring(RA, LCC).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena, LAtomos),
    listatom_liststring(LAtomos, LCadenas).

digito("0"). digito("1"). digito("2"). digito("3"). digito("4").
digito("5"). digito("6"). digito("7"). digito("8"). digito("9").

flotantes_l([D|R]) :- digito(D), parte_entera(R).

parte_entera([D|R]) :- digito(D), parte_entera(R).
parte_entera(["."|R]) :- parte_decimal(R).

parte_decimal([D]) :- digito(D).                          % fin
parte_decimal([D|R]) :- digito(D), parte_decimal(R).      % sigue el (Entero)
parte_decimal([D, " "|R]) :- digito(D), flotantes_l(R).   % " " (Flotantes)

flotantes(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    flotantes_l(L).

"""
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

listatom_liststring([], []).
listatom_liststring([A|RA], [C|LCC]) :-
    atom_string(A, C),
    listatom_liststring(RA, LCC).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena, LAtomos),
    listatom_liststring(LAtomos, LCadenas).

hex(C) :- sub_string("0123456789ABCDEFabcdef", _, 1, _, C).

grupos(1, [A, B]) :- hex(A), hex(B).               % ultimo grupo
grupos(N, [A, B, ":"|R]) :-                        % grupo ":" resto
    N > 1,
    hex(A), hex(B),
    N1 is N - 1,
    grupos(N1, R).

mac_ad(Cadena) :-
    string(Cadena),
    string_to_liststring(Cadena, L),
    grupos(6, L).


"""
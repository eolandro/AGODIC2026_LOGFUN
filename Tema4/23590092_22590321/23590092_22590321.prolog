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
integer_s(Cadena) :-
    string_to_liststring(Cadena, Lista),
    validarInteger(Lista).

validarInteger(['-' | R]) :-
    validarlistaNumero(R).

validarInteger([P]) :-
    is_digit(P).

validarInteger([P | R]) :-
    is_digit(P),
    validarlistaNumero(R).

validarlistaNumero([P]) :-
    is_digit(P).

validarlistaNumero([P | R]) :-
    is_digit(P),
    validarlistaNumero(R).

string_to_liststring(Cadena, Lista) :-
    string_chars(Cadena, Lista).

is_digit(C) :-
    char_type(C, digit).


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
escape(Cadena) :-
    string_chars(Cadena, Lista),
    validarEscape(Lista).

% Caracteres de escape permitidos
validarEscape(['"']).
validarEscape(['\\']).
validarEscape(['/']).
validarEscape(['b']).
validarEscape(['f']).
validarEscape(['n']).
validarEscape(['r']).
validarEscape(['t']).

% Secuencia Unicode: u seguida de cuatro digitos hexadecimales
validarEscape(['u', A, B, C, D]) :-
    is_hex_digit(A),
    is_hex_digit(B),
    is_hex_digit(C),
    is_hex_digit(D).
    
% Validar Hexadecimales
is_hex_digit(C) :-
    char_type(C, digit).

is_hex_digit(C) :-
    char_type(C, alpha),
    downcase_atom(C, Minuscula),
    member(Minuscula, [a,b,c,d,e,f]).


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
exponent(Cadena) :-
    string_chars(Cadena, Lista),
    validarExponent(Lista).

% Exponente vacio
validarExponent([]).

% E mayuscula
validarExponent(['E']).

% e minuscula
validarExponent(['e']).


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
fraction(Cadena) :-
    string_chars(Cadena, Lista),
    validarFraction(Lista).

% Fraccion vacia
validarFraction([]).

% Punto seguido de al menos un digito
validarFraction(['.' | R]) :-
    validarlistaNumero(R).

% Validar un solo digito
validarlistaNumero([P]) :-
    is_digit(P).

% Validar varios digitos
validarlistaNumero([P | R]) :-
    is_digit(P),
    validarlistaNumero(R).

% Comprobar que sea un digito
is_digit(C) :-
    char_type(C, digit).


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
cadenas(Cadena) :-
    string_chars(Cadena, Lista),
    validarCadenas(Lista).

% No permitir una cadena vacia
validarCadenas([]) :-
    fail.

% Validar una letra o numero
validarCadenas([C | R]) :-
    (   char_type(C, alnum)
    ;   C = 'Ñ'
    ;   C = 'ñ'
    ),
    validarResto(R).

% Permitir espacios entre palabras
validarResto([]).

validarResto([' ' | R]) :-
    validarCadenas(R).

validarResto([C | R]) :-
    (   char_type(C, alnum)
    ;   C = 'Ñ'
    ;   C = 'ñ'
    ),
    validarResto(R).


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
enteros(Cadena) :-
    string_chars(Cadena, Lista),
    validarEnteros(Lista).

% Validar que el primer elemento sea un numero
validarEnteros(Lista) :-
    validarNumero(Lista).

% Validar uno o varios digitos
validarNumero([P]) :-
    char_type(P, digit).

validarNumero([P | R]) :-
    char_type(P, digit),
    validarNumero(R).

% Validar numeros separados por espacios
validarRestoEnteros([]).

validarRestoEnteros([' ' | R]) :-
    validarNumero(R).

validarNumero([P | R]) :-
    char_type(P, digit),
    (   R = []
    ;   validarRestoEnteros(R)
    ).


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
enteros(Cadena) :-
    string_chars(Cadena, Lista),
    separarNumeros(Lista).

% Validar una secuencia de numeros
separarNumeros(Lista) :-
    tomarDigitos(Lista, Resto),
    validarSiguiente(Resto).

% Tomar los digitos de un numero
tomarDigitos([P | R], Resto) :-
    char_type(P, digit),
    tomarDigitosR(R, Resto).

tomarDigitosR([P | R], Resto) :-
    char_type(P, digit),
    !,
    tomarDigitosR(R, Resto).

tomarDigitosR(Resto, Resto).

% Validar numeros separados por espacios
validarSiguiente([]).

validarSiguiente([' ' | R]) :-
    separarNumeros(R).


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

flotantes(Cadena) :-
    split_string(Cadena," ","",Lista),
    validar_flotantes(Lista).

validar_flotantes([P]) :-
    validar_flotante(P).

validar_flotantes([P|R]) :-
    validar_flotante(P),
    validar_flotantes(R).

validar_flotante(Cadena) :-
    split_string(Cadena,".","",[Entero,Decimal]),
    validar_entero(Entero),
    validar_entero(Decimal).

validar_entero(Cadena) :-
    string_to_liststring(Cadena,R),
    validarlistaNumero(R).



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

cadenas(Cadena) :-
    split_string(Cadena," ","",Lista),
    validar_cadenas(Lista).

validar_cadenas([P]) :-
    string_to_liststring(P,R),
    validar_caracteres(R).

validar_cadenas([P|R]) :-
    string_to_liststring(P,L),
    validar_caracteres(L),
    validar_cadenas(R).

validar_caracteres([P]) :-
    is_letter(P).

validar_caracteres([P|R]) :-
    is_caracter_valido(P),
    validar_caracteres(R).

is_caracter_valido(P) :-
    is_letter(P).

is_caracter_valido(P) :-
    is_digit(P).


sen_data(Cadena) :-
    split_string(Cadena,"<>","",["datas",Contenido,"/datas"]),
    cadenas(Contenido).

sen_data(Cadena) :-
    split_string(Cadena,"<>","",["datai",Contenido,"/datai"]),
    enteros(Contenido).

sen_data(Cadena) :-
    split_string(Cadena,"<>","",["dataf",Contenido,"/dataf"]),
    flotantes(Contenido).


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
    split_string(Cadena,"<>","",["conf"|R]),
    validar_data_conf(R).

validar_data_conf(["/conf"]).

validar_data_conf(["datas",Contenido,"/datas"|R]) :-
    cadenas(Contenido),
    validar_data_conf(R).

validar_data_conf(["datai",Contenido,"/datai"|R]) :-
    enteros(Contenido),
    validar_data_conf(R).

validar_data_conf(["dataf",Contenido,"/dataf"|R]) :-
    flotantes(Contenido),
    validar_data_conf(R).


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

ipv6(Cadena) :-
    split_string(Cadena,":","",[
        A,B,C,D,E,F,G,H
    ]),
    validar_grupo_ipv6(A),
    validar_grupo_ipv6(B),
    validar_grupo_ipv6(C),
    validar_grupo_ipv6(D),
    validar_grupo_ipv6(E),
    validar_grupo_ipv6(F),
    validar_grupo_ipv6(G),
    validar_grupo_ipv6(H).

validar_grupo_ipv6(Cadena) :-
    string_to_liststring(Cadena,[A,B,C,D]),
    is_hex(A),
    is_hex(B),
    is_hex(C),
    is_hex(D).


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

php_var(Cadena) :-
    string_to_liststring(Cadena,["$"|R]),
    validar_inicio_php(R).

validar_inicio_php([P|R]) :-
    (is_letter(P); P == "_"),
    validar_resto_php(R).

validar_resto_php([]).

validar_resto_php([P|R]) :-
    (is_letter(P); is_digit(P); P == "_"),
    validar_resto_php(R).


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

mac_ad(Cadena) :-
    split_string(Cadena,":","",[
        A,B,C,D,E,F
    ]),
    validar_grupo_mac(A),
    validar_grupo_mac(B),
    validar_grupo_mac(C),
    validar_grupo_mac(D),
    validar_grupo_mac(E),
    validar_grupo_mac(F).

validar_grupo_mac(Cadena) :-
    string_to_liststring(Cadena,[A,B]),
    is_hex(A),
    is_hex(B).


listatom_liststring([A],[C]) :- atom_string(A,C).
listatom_liststring([A|RA],[C|LCC]) :-
	listatom_liststring(RA,LCC), atom_string(A,C).


string_to_liststring(Cadena,LCadenas) :-
	string_chars(Cadena,LAtomos),
	listatom_liststring(LAtomos,LCadenas).


validarlistaNumero([P]) :- is_digit(P).
validarlistaNumero([P|R]) :- is_digit(P), validarlistaNumero(R).

numero19("1").
numero19("2").
numero19("3").
numero19("4").
numero19("5").
numero19("6").
numero19("7").
numero19("8").
numero19("9").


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


letra("A"). letra("B"). letra("C"). letra("D"). letra("E").
letra("F"). letra("G"). letra("H"). letra("I"). letra("J").
letra("K"). letra("L"). letra("M"). letra("N"). letra("Ñ").
letra("O"). letra("P"). letra("Q"). letra("R"). letra("S").
letra("T"). letra("U"). letra("V"). letra("W"). letra("X").
letra("Y"). letra("Z").
letra("a"). letra("b"). letra("c"). letra("d"). letra("e").
letra("f"). letra("g"). letra("h"). letra("i"). letra("j").
letra("k"). letra("l"). letra("m"). letra("n"). letra("ñ").
letra("o"). letra("p"). letra("q"). letra("r"). letra("s").
letra("t"). letra("u"). letra("v"). letra("w"). letra("x").
letra("y"). letra("z").


/* ##R001##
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
 */

integer_s(Cadena) :-
	string(Cadena),
	string_to_liststring(Cadena,Lista),
	validarInteger(Lista).

validarInteger(["-"|R]) :- validarEnteroSinSigno(R).
validarInteger([P|R]) :- validarEnteroSinSigno([P|R]).

validarEnteroSinSigno([P]) :- is_digit(P).
validarEnteroSinSigno([P|R]) :- numero19(P), validarlistaNumero(R).


/* ##R002##
##10##
"""
Realice un predicado que valide el no terminal 'Escape'
Segun la especificacion de json. 10 pts

% escape("u0000").
% true
% escape("n").
% true
% escape("b").
% true
% escape("u0000").
% true
*/

escape(Cadena) :-
	string(Cadena),
	string_to_liststring(Cadena,Lista),
	validarEscape(Lista).

validarEscape(["\""]).
validarEscape(["\\"]).
validarEscape(["/"]).
validarEscape(["b"]).
validarEscape(["f"]).
validarEscape(["n"]).
validarEscape(["r"]).
validarEscape(["t"]).
validarEscape(["u",A,B,C,D]) :- dh(A), dh(B), dh(C), dh(D).


/* ##R003##
##10##
"""
Realice un predicado que valide el no terminal 'exponent'

% exponent("").
% true
% exponent("E").
% true
% exponent("e").
% true
*/

exponent("").
exponent(Cadena) :-
	string(Cadena),
	string_to_liststring(Cadena,Lista),
	validarExponent(Lista).

letraE("E").
letraE("e").

validarExponent([E]) :- letraE(E).
validarExponent([E|R]) :- letraE(E), validarSignoDigitos(R).

validarSignoDigitos(["+"|R]) :- validarlistaNumero(R).
validarSignoDigitos(["-"|R]) :- validarlistaNumero(R).
validarSignoDigitos([P|R]) :- validarlistaNumero([P|R]).


/*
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
*/

fraction("").
fraction(Cadena) :-
	string(Cadena),
	string_to_liststring(Cadena,Lista),
	validarFraction(Lista).

validarFraction(["."|R]) :- validarlistaNumero(R).


/*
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
% false        */


cadena(Cadena) :-
	string_to_liststring(Cadena,Lista),
	validarCadena(Lista).

caracterCadena(C) :- letra(C).
caracterCadena(C) :- is_digit(C).

validarCadena([P]) :- caracterCadena(P).
validarCadena([P|R]) :- caracterCadena(P), validarCadena(R).


cadenas(Cadena) :-
	string(Cadena),
	split_string(Cadena," ","",Lista),
	validarCadenas(Lista).

validarCadenas([P]) :- cadena(P).
validarCadenas([P|R]) :- cadena(P), validarCadenas(R).


/*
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
*/

entero(Cadena) :-
	string_to_liststring(Cadena,Lista),
	validarlistaNumero(Lista).


enteros(Cadena) :-
	string(Cadena),
	split_string(Cadena," ","",Lista),
	validarEnteros(Lista).

validarEnteros([P]) :- entero(P).
validarEnteros([P|R]) :- entero(P), validarEnteros(R).


/*
##R007##
##10##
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
*/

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
*/


flotante(Cadena) :-
	split_string(Cadena,".","",[E,D]),
	parteEntera(E),
	entero(D).

parteEntera(E) :- entero(E).
parteEntera(E) :-
	string_to_liststring(E,["-"|R]),
	validarlistaNumero(R).


flotantes(Cadena) :-
	string(Cadena),
	split_string(Cadena," ","",Lista),
	validarFlotantes(Lista).

validarFlotantes([P]) :- flotante(P).
validarFlotantes([P|R]) :- flotante(P), validarFlotantes(R).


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
*/

sen_data(Cadena) :-
	string(Cadena),
	split_string(Cadena," ","",Lista),
	validarSenData(Lista).

validarSenData(Lista) :- validarData(Lista).
validarSenData(Lista) :- validarConf(Lista).


dato("cadena",C) :- cadena(C).
dato("entero",C) :- entero(C).
dato("flotante",C) :- flotante(C).


apertura("<datas>","cadena").
apertura("<datai>","entero").
apertura("<dataf>","flotante").

cierre("</datas>","cadena").
cierre("</datai>","entero").
cierre("</dataf>","flotante").


validarData([Abre|R]) :- apertura(Abre,Tipo), restoData(R,Tipo).

restoData([P,Cierra],Tipo) :- dato(Tipo,P), cierre(Cierra,Tipo).
restoData([P|R],Tipo) :- dato(Tipo,P), restoData(R,Tipo).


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
*/

inicioConf("<conf><datas>","cadena").
inicioConf("<conf><datai>","entero").
inicioConf("<conf><dataf>","flotante").


finConf("</datas></conf>","cadena").
finConf("</datai></conf>","entero").
finConf("</dataf></conf>","flotante").


cambio("</datas><datas>","cadena","cadena").
cambio("</datas><datai>","cadena","entero").
cambio("</datas><dataf>","cadena","flotante").
cambio("</datai><datas>","entero","cadena").
cambio("</datai><datai>","entero","entero").
cambio("</datai><dataf>","entero","flotante").
cambio("</dataf><datas>","flotante","cadena").
cambio("</dataf><datai>","flotante","entero").
cambio("</dataf><dataf>","flotante","flotante").

documento(Cadena) :-
	string(Cadena),
	split_string(Cadena," ","",Lista),
	validarConf(Lista).

validarConf([Inicio|R]) :- inicioConf(Inicio,Tipo), restoConf(R,Tipo).

restoConf([P,Fin],Tipo) :- dato(Tipo,P), finConf(Fin,Tipo).
restoConf([P,Cambio|R],Tipo) :-
	dato(Tipo,P), cambio(Cambio,Tipo,Tipo2), restoConf(R,Tipo2).
restoConf([P|R],Tipo) :- dato(Tipo,P), restoConf(R,Tipo).


/*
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
  */


ipv6(Cadena) :-
	string(Cadena),
	split_string(Cadena,":","",[A,B,C,D,E,F,G,H]),
	grupoIpv6(A),
	grupoIpv6(B),
	grupoIpv6(C),
	grupoIpv6(D),
	grupoIpv6(E),
	grupoIpv6(F),
	grupoIpv6(G),
	grupoIpv6(H).


grupoIpv6(Grupo) :-
	string_to_liststring(Grupo,Lista),
	validarGrupoIpv6(Lista).

validarGrupoIpv6([A]) :- dh(A).
validarGrupoIpv6([A,B]) :- dh(A), dh(B).
validarGrupoIpv6([A,B,C]) :- dh(A), dh(B), dh(C).
validarGrupoIpv6([A,B,C,D]) :- dh(A), dh(B), dh(C), dh(D).


/*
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
 */

php_var(Cadena) :-
	string(Cadena),
	string_to_liststring(Cadena,Lista),
	validarPhpVar(Lista).


inicioPhp(C) :- letra(C).
inicioPhp("_").


restoPhp(C) :- inicioPhp(C).
restoPhp(C) :- is_digit(C).

validarPhpVar(["$",P]) :- inicioPhp(P).
validarPhpVar(["$",P|R]) :- inicioPhp(P), validarRestoPhp(R).

validarRestoPhp([P]) :- restoPhp(P).
validarRestoPhp([P|R]) :- restoPhp(P), validarRestoPhp(R).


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
*/

mac_ad(Cadena) :-
	string(Cadena),
	string_to_liststring(Cadena,[A1,A2,":",B1,B2,":",C1,C2,":",D1,D2,":",E1,E2,":",F1,F2]),
	dh(A1), dh(A2),
	dh(B1), dh(B2),
	dh(C1), dh(C2),
	dh(D1), dh(D2),
	dh(E1), dh(E2),
	dh(F1), dh(F2).

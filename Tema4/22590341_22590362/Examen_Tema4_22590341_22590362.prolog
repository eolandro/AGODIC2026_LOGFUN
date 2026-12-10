prueba(Titulo, Meta) :-
    format("~w -> ", [Titulo]),
    (   once(Meta)
    ->  writeln(true)
    ;   writeln(false)
    ).

%  PREDICADOS AUXILIARES

% Convierte una cadena en una lista de cadenas de un caracter
listatom_liststring([A],[C]) :- atom_string(A,C).
listatom_liststring([A|RA],[C|LCC]) :-
    listatom_liststring(RA,LCC),
    atom_string(A,C).

string_to_liststring(Cadena, LCadenas) :-
    string_chars(Cadena,LAtomos),
    listatom_liststring(LAtomos,LCadenas).

% <digito> ::= [0-9]
digito("0"). digito("1"). digito("2"). digito("3"). digito("4").
digito("5"). digito("6"). digito("7"). digito("8"). digito("9").

% <dh> ::= [0-9] | [a-f] | [A-F]
dh(D) :- digito(D).
dh("a"). dh("b"). dh("c"). dh("d"). dh("e"). dh("f").
dh("A"). dh("B"). dh("C"). dh("D"). dh("E"). dh("F").

% <letra> ::= [a-z] | [A-Z]
letra(L) :-
    string_chars(L,[Ch]),
    char_code(Ch,X),
    (   X >= 65, X =< 90
    ;   X >= 97, X =< 122
    ).

% Lista no vacia de digitos
lista_digitos([D])     :- digito(D).
lista_digitos([D|R])   :- digito(D), lista_digitos(R).

% Lista no vacia de digitos hexadecimales
lista_dh([D])   :- dh(D).
lista_dh([D|R]) :- dh(D), lista_dh(R).

%  R001  <integer> ::= <digit> | <onenine> <digits> | "-" <digit> | "-" <onenine> <digits>

onenine("1"). onenine("2"). onenine("3"). onenine("4"). onenine("5").
onenine("6"). onenine("7"). onenine("8"). onenine("9").

integer_lista([D])       :- digito(D).
integer_lista([P|R])     :- onenine(P), lista_digitos(R).
integer_lista(["-",D])   :- digito(D).
integer_lista(["-",P|R]) :- onenine(P), lista_digitos(R).

integer_s(Cadena) :-
    string_to_liststring(Cadena, Lista),
    integer_lista(Lista).

%  PRUEBAS
:- writeln("R001").
:- prueba("integer_s(1)",  integer_s("1")).
:- prueba("integer_s(10)", integer_s("10")).
:- prueba("integer_s(-1)", integer_s("-1")).


%  R002  <escape> ::= "\"" | "\\" | "/" | "b" | "f" | "n" | "r" | "t" | "u" <hex> <hex> <hex> <hex>

escape("\"").
escape("\\").
escape("/").
escape("b").
escape("f").
escape("n").
escape("r").
escape("t").
escape(Cadena) :-
    string_to_liststring(Cadena, ["u",H1,H2,H3,H4]),
    dh(H1), dh(H2), dh(H3), dh(H4).

%  PRUEBAS
:- writeln("R002").
:- prueba("escape(\\\")",  escape("\"")).
:- prueba("escape(n)",     escape("n")).
:- prueba("escape(b)",     escape("b")).
:- prueba("escape(u0000)", escape("u0000")).


%  R003  <exponent> ::= "" | "E" <sign> <digits> | "e" <sign> <digits>

signo("+").
signo("-").

exponent_lista([]).
exponent_lista(["E",S|R]) :- signo(S), lista_digitos(R).
exponent_lista(["E"|R])   :- lista_digitos(R).
exponent_lista(["e",S|R]) :- signo(S), lista_digitos(R).
exponent_lista(["e"|R])   :- lista_digitos(R).

exponent("") :- !.
exponent(Cadena) :-
    string_to_liststring(Cadena, Lista),
    exponent_lista(Lista).

%  PRUEBAS
:- writeln("R003").
:- prueba("exponent()",  exponent("")).
:- prueba("exponent(E)", exponent("E")).
:- prueba("exponent(e)", exponent("e")).


%  R004  <fraction> ::= "" | "." <digits>

fraction("").
fraction(Cadena) :-
    string_to_liststring(Cadena, ["."|R]),
    lista_digitos(R).

%  PRUEBAS
:- writeln("R004").
:- prueba("fraction()",      fraction("")).
:- prueba("fraction(.00)",   fraction(".00")).
:- prueba("fraction(.1416)", fraction(".1416")).


%  R005  <Cadenas> ::= <Cadena> | <Cadena> " " <Cadenas>
%        <Cadena>  ::= "[A-Za-zÑñ0-9]+"

char_cadena(C) :- letra(C).
char_cadena("Ñ").
char_cadena("ñ").
char_cadena(C) :- digito(C).

lista_char_cadena([C])   :- char_cadena(C).
lista_char_cadena([C|R]) :- char_cadena(C), lista_char_cadena(R).

cadena(Cadena) :-
    string_to_liststring(Cadena, Lista),
    lista_char_cadena(Lista).

lista_cadenas([C])   :- cadena(C).
lista_cadenas([C|R]) :- cadena(C), lista_cadenas(R).

cadenas(Cadena) :-
    split_string(Cadena, " ", "", Partes),
    lista_cadenas(Partes).

%  PRUEBAS
:- writeln("R005").
:- prueba("cadenas(Leonardo Sistemas)", cadenas("Leonardo Sistemas")).
:- prueba("cadenas(Hola Mundo)",        cadenas("Hola Mundo")).
:- prueba("cadenas(10 20 30 40)",       cadenas("10 20 30 40")).
:- prueba("cadenas(10 + * %)",          cadenas("10 + * %")).


%  R006  <Enteros> ::= <Entero> | <Entero> " " <Enteros>
%        <Entero>  ::= "[0-9]+"

entero_pos(Cadena) :-
    string_to_liststring(Cadena, Lista),
    lista_digitos(Lista).

lista_enteros_pos([E])   :- entero_pos(E).
lista_enteros_pos([E|R]) :- entero_pos(E), lista_enteros_pos(R).

enteros_r006(Cadena) :-
    split_string(Cadena, " ", "", Partes),
    lista_enteros_pos(Partes).

%  PRUEBAS
:- writeln("R006").
:- prueba("enteros(Leonardo Sistemas)", enteros_r006("Leonardo Sistemas")).
:- prueba("enteros(Hola Mundo)",        enteros_r006("Hola Mundo")).
:- prueba("enteros(10 20 30 40)",       enteros_r006("10 20 30 40")).
:- prueba("enteros(10 + * %)",          enteros_r006("10 + * %")).


%  R007  <enteros> ::= <entero> | <entero> " " <enteros>
%        <entero>  ::= ["-"] <digito>+
entero(Cadena) :-
    string_to_liststring(Cadena, Lista),
    entero_lista(Lista).

entero_lista(["-"|R]) :- lista_digitos(R).
entero_lista(L)       :- lista_digitos(L).

enteros(Cadena) :-
    split_string(Cadena, " ", "", Partes),
    lista_enteros(Partes).

lista_enteros([E])   :- entero(E).
lista_enteros([E|R]) :- entero(E), lista_enteros(R).

%  PRUEBAS
:- writeln("R007").
:- prueba("enteros(Leonardo Sistemas)", enteros("Leonardo Sistemas")).
:- prueba("enteros(Hola Mundo)",        enteros("Hola Mundo")).
:- prueba("enteros(10 20 30 40)",       enteros("10 20 30 40")).
:- prueba("enteros(10 + * %)",          enteros("10 + * %")).


%  R008  <flotantes> ::= <flotante> | <flotante> " " <flotantes>
%        <flotante>  ::= ["-"] <digito>+ "." <digito>+

flotante(Cadena) :-
    split_string(Cadena, ".", "", [Ent, Dec]),
    entero(Ent),
    string_to_liststring(Dec, LDec),
    lista_digitos(LDec).

flotantes(Cadena) :-
    split_string(Cadena, " ", "", Partes),
    lista_flotantes(Partes).

lista_flotantes([F])   :- flotante(F).
lista_flotantes([F|R]) :- flotante(F), lista_flotantes(R).

%  PRUEBAS
:- writeln("R008").
:- prueba("flotantes(Leonardo Sistemas)", flotantes("Leonardo Sistemas")).
:- prueba("flotantes(Hola Mundo)",        flotantes("Hola Mundo")).
:- prueba("flotantes(10 20 30 40)",       flotantes("10 20 30 40")).
:- prueba("flotantes(10.0 1.1 2.3)",      flotantes("10.0 1.1 2.3")).

%  R009  <data>  ::= <datas> | <datai> | <dataf>
%        <datas> ::= "<datas> " <texto> " </datas>"
%        <datai> ::= "<datai> " <enteros> " </datai>"
%        <dataf> ::= "<dataf> " <flotantes> " </dataf>"

% texto: no vacio y sin '<' ni '>'
texto(Cadena) :-
    Cadena \== "",
    \+ sub_string(Cadena, _, _, _, "<"),
    \+ sub_string(Cadena, _, _, _, ">").

sen_data(Cadena) :-
    string_concat("<datas> ", Resto, Cadena),
    string_concat(Cuerpo, " </datas>", Resto),
    texto(Cuerpo).
sen_data(Cadena) :-
    string_concat("<datai> ", Resto, Cadena),
    string_concat(Cuerpo, " </datai>", Resto),
    enteros(Cuerpo).
sen_data(Cadena) :-
    string_concat("<dataf> ", Resto, Cadena),
    string_concat(Cuerpo, " </dataf>", Resto),
    flotantes(Cuerpo).

%  PRUEBAS
:- writeln("R009").
:- prueba("sen_data(<datas> Leonardo Sistemas </datas>)",
          sen_data("<datas> Leonardo Sistemas </datas>")).
:- prueba("sen_data(<datai> 10 20 30 40 </datai>)",
          sen_data("<datai> 10 20 30 40 </datai>")).
:- prueba("sen_data(<dataf> 2.54 2.0 -1.0 3.14 </dataf>)",
          sen_data("<dataf> 2.54 2.0 -1.0 3.14 </dataf>")).
:- prueba("sen_data(<datai> 10 2.5 </datai>)   (falso)",
          sen_data("<datai> 10 2.5 </datai>")).

%  R010  <conf> ::= "<conf>" <lista_data> "</conf>"
%        <lista_data> ::= <data> | <data> <lista_data>

lista_data(Cadena) :- sen_data(Cadena).
lista_data(Cadena) :-
    string_concat(A, B, Cadena),
    A \== "", B \== "",
    sen_data(A),
    lista_data(B).

conf(Cadena) :-
    string_concat("<conf>", Resto, Cadena),
    string_concat(Cuerpo, "</conf>", Resto),
    lista_data(Cuerpo).

%  PRUEBAS
:- writeln("R010").
:- prueba("conf(<conf><datas> Leonardo Sistemas </datas></conf>)",
          conf("<conf><datas> Leonardo Sistemas </datas></conf>")).
:- prueba("conf(<conf><datai> 10 20 30 40 </datai></conf>)",
          conf("<conf><datai> 10 20 30 40 </datai></conf>")).
:- prueba("conf(<conf><dataf> 2.54 2.0 -1.0 3.14 </dataf><datai> 10 20 30 40 </datai></conf>)",
          conf("<conf><dataf> 2.54 2.0 -1.0 3.14 </dataf><datai> 10 20 30 40 </datai></conf>")).
:- prueba("conf(<conf></conf>)  (falso)", conf("<conf></conf>")).

%  R011  IPv6 sin comprimir: 8 grupos de 1 a 4 digitos hex separados por ":"

grupo_hex(Cadena) :-
    string_length(Cadena, Len),
    Len >= 1, Len =< 4,
    string_to_liststring(Cadena, Lista),
    lista_dh(Lista).

grupos_hex([G])   :- grupo_hex(G).
grupos_hex([G|R]) :- grupo_hex(G), grupos_hex(R).

ipv6(Cadena) :-
    split_string(Cadena, ":", "", Grupos),
    length(Grupos, 8),
    grupos_hex(Grupos).

%  PRUEBAS
:- writeln("R011").
:- prueba("ipv6(2001:0db8:85a3:08d3:1319:8a2e:0370:7334)",
          ipv6("2001:0db8:85a3:08d3:1319:8a2e:0370:7334")).
:- prueba("ipv6(2001:0DB8:0000:0000:0000:0000:1428:57ab)",
          ipv6("2001:0DB8:0000:0000:0000:0000:1428:57ab")).
:- prueba("ipv6(2001:db8:aaaa:bbbb:cccc:dddd:eeee:0001)",
          ipv6("2001:db8:aaaa:bbbb:cccc:dddd:eeee:0001")).
:- prueba("ipv6(2001:db8::1)   (falso)", ipv6("2001:db8::1")).
:- prueba("ipv6(2001:0db8:85a3:08d3:1319:8a2e:0370:733g)   (falso)",
          ipv6("2001:0db8:85a3:08d3:1319:8a2e:0370:733g")).

%  R012  Variable PHP:  '$' <inicio> <resto>*
%        <inicio> ::= letra | "_" | caracter 0x7f-0xff
%        <resto>  ::= <inicio> | digito


inicio_php(C) :- letra(C).
inicio_php("_").
inicio_php(C) :-
    string_chars(C,[Ch]),
    char_code(Ch,X),
    X >= 127, X =< 255.

resto_php(C) :- inicio_php(C).
resto_php(C) :- digito(C).

lista_resto_php([]).
lista_resto_php([C|R]) :- resto_php(C), lista_resto_php(R).

php_var(Cadena) :-
    string_to_liststring(Cadena, ["$",P|R]),
    inicio_php(P),
    lista_resto_php(R).

%  PRUEBAS
:- writeln("R012").
:- prueba("php_var($hola)", php_var("$hola")).
:- prueba("php_var($_h)",   php_var("$_h")).
:- prueba("php_var($h111)", php_var("$h111")).
:- prueba("php_var($1abc) (falso)", php_var("$1abc")).
:- prueba("php_var(hola) (falso)", php_var("hola")).

%  R013  Direccion MAC: 6 grupos de 2 digitos hex separados por ":"

byte_hex(Cadena) :-
    string_to_liststring(Cadena, [A,B]),
    dh(A), dh(B).

bytes_hex([B])   :- byte_hex(B).
bytes_hex([B|R]) :- byte_hex(B), bytes_hex(R).

mac_ad(Cadena) :-
    split_string(Cadena, ":", "", Grupos),
    length(Grupos, 6),
    bytes_hex(Grupos).

%  PRUEBAS
:- writeln("R013").
:- prueba("mac_ad(08:9e:01:6f:2e:41)", mac_ad("08:9e:01:6f:2e:41")).
:- prueba("mac_ad(ff:ff:01:6f:2e:41)", mac_ad("ff:ff:01:6f:2e:41")).
:- prueba("mac_ad(00:00:00:00:00:00)", mac_ad("00:00:00:00:00:00")).
:- prueba("mac_ad(00:00:00:00:00) (falso)", mac_ad("00:00:00:00:00")).
:- prueba("mac_ad(gg:00:00:00:00:00) (falso)", mac_ad("gg:00:00:00:00:00")).

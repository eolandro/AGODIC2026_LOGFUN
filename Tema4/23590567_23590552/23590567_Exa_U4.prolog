% ====================================================================
% PREDICADOS BASE (DE LOS APUNTES)
% ====================================================================
listatom_liststring([A],[C]) :- atom_string(A,C).
listatom_liststring([A|RA],[C|LCC]) :-
    listatom_liststring(RA,LCC),
    atom_string(A,C).

string_to_liststring(Cadena,LCadenas) :-
    string_chars(Cadena,LAtomos),
    listatom_liststring(LAtomos,LCadenas).

%%R001##
%%20##
digito_r1(N) :- is_digit(N).

digito_1_9("1").
digito_1_9("2").
digito_1_9("3").
digito_1_9("4").
digito_1_9("5").
digito_1_9("6").
digito_1_9("7").
digito_1_9("8").
digito_1_9("9").

digitos_r1([D]) :- digito_r1(D).
digitos_r1([D|R]) :- digito_r1(D), digitos_r1(R).

int_l(["0"]).
int_l([D]) :- digito_1_9(D).
int_l([D|R]) :- digito_1_9(D), digitos_r1(R).
int_l(["-","0"]).
int_l(["-",D]) :- digito_1_9(D).
int_l(["-",D|R]) :- digito_1_9(D), digitos_r1(R).

integer_s(Cadena) :-
    string_to_liststring(Cadena, L),
    int_l(L).

%%R002##
%%10##
hex_r2("a").
hex_r2("b").
hex_r2("c").
hex_r2("d").
hex_r2("e").
hex_r2("f").
hex_r2("A").
hex_r2("B").
hex_r2("C").
hex_r2("D").
hex_r2("E").
hex_r2("F").
hex_r2(N) :- is_digit(N).

escape("\"").
escape("\\").
escape("/").
escape("b").
escape("f").
escape("n").
escape("r").
escape("t").
escape(Cadena) :-
    string_to_liststring(Cadena, ["u", H1, H2, H3, H4]),
    hex_r2(H1),
    hex_r2(H2),
    hex_r2(H3),
    hex_r2(H4).

%%R003##
%%10##
signo_r3("+").
signo_r3("-").

letra_exp("E").
letra_exp("e").

digito_r3(N) :- is_digit(N).

digitos_r3([D]) :- digito_r3(D).
digitos_r3([D|R]) :- digito_r3(D), digitos_r3(R).

exp_cola(R) :- digitos_r3(R).
exp_cola([S|R]) :- signo_r3(S), digitos_r3(R).

exponent("").
exponent("E").
exponent("e").
exponent(Cadena) :-
    string_to_liststring(Cadena, [E|R]),
    letra_exp(E),
    exp_cola(R).

%%R004##
%%10##
digito_r4(N) :- is_digit(N).

digitos_r4([D]) :- digito_r4(D).
digitos_r4([D|R]) :- digito_r4(D), digitos_r4(R).

fraction("").
fraction(Cadena) :-
    string_to_liststring(Cadena, ["."|R]),
    digitos_r4(R).

%%R005##
%%10##
letra_r5("a"). 
letra_r5("b"). 
letra_r5("c"). 
letra_r5("d"). 
letra_r5("e").
letra_r5("f"). 
letra_r5("g"). 
letra_r5("h"). 
letra_r5("i"). 
letra_r5("j").
letra_r5("k"). 
letra_r5("l"). 
letra_r5("m"). 
letra_r5("n"). 
letra_r5("ñ").
letra_r5("o"). 
letra_r5("p"). 
letra_r5("q"). 
letra_r5("r"). 
letra_r5("s").
letra_r5("t"). 
letra_r5("u"). 
letra_r5("v"). 
letra_r5("w"). 
letra_r5("x").
letra_r5("y"). 
letra_r5("z").
letra_r5("A"). 
letra_r5("B"). 
letra_r5("C"). 
letra_r5("D"). 
letra_r5("E").
letra_r5("F"). 
letra_r5("G"). 
letra_r5("H"). 
letra_r5("I"). 
letra_r5("J").
letra_r5("K"). 
letra_r5("L"). 
letra_r5("M"). 
letra_r5("N"). 
letra_r5("Ñ").
letra_r5("O"). 
letra_r5("P"). 
letra_r5("Q"). 
letra_r5("R"). 
letra_r5("S").
letra_r5("T"). 
letra_r5("U"). 
letra_r5("V"). 
letra_r5("W"). 
letra_r5("X").
letra_r5("Y"). 
letra_r5("Z").

char_cadena(C) :- letra_r5(C).
char_cadena(C) :- is_digit(C).

cadena_l([C]) :- char_cadena(C).
cadena_l([C|R]) :- char_cadena(C), cadena_l(R).

cadena(Cadena) :-
    string_to_liststring(Cadena, L),
    cadena_l(L).

cadenas_l([C]) :- cadena(C).
cadenas_l([C|R]) :- cadena(C), cadenas_l(R).

cadenas(Cadena) :-
    split_string(Cadena, " ", "", L),
    cadenas_l(L).

%%R006##
%%10##
entero_l([D]) :- is_digit(D).

entero_l([D|R]) :- is_digit(D), entero_l(R).

entero(Cadena) :-
    string_to_liststring(Cadena, L),
    entero_l(L).

enteros_l([E]) :- entero(E).

enteros_l([E|R]) :- entero(E), enteros_l(R).

enteros(Cadena) :-
    split_string(Cadena, " ", "", L),
    enteros_l(L).




%%R011##
%%40##
hex_r11("a"). 
hex_r11("b"). 
hex_r11("c"). 
hex_r11("d"). 
hex_r11("e"). 
hex_r11("f").
hex_r11("A"). 
hex_r11("B"). 
hex_r11("C"). 
hex_r11("D"). 
hex_r11("E"). 
hex_r11("F").
hex_r11(N) :- is_digit(N).

hexteto_l([H1]) :- hex_r11(H1).
hexteto_l([H1,H2]) :- hex_r11(H1), hex_r11(H2).
hexteto_l([H1,H2,H3]) :- hex_r11(H1), hex_r11(H2), hex_r11(H3).
hexteto_l([H1,H2,H3,H4]) :- hex_r11(H1), hex_r11(H2), hex_r11(H3), hex_r11(H4).

hexteto(Cadena) :-
    string_to_liststring(Cadena, L),
    hexteto_l(L).

ipv6(Cadena) :-
    split_string(Cadena, ":", "", [G1,G2,G3,G4,G5,G6,G7,G8]),
    hexteto(G1),
    hexteto(G2),
    hexteto(G3),
    hexteto(G4),
    hexteto(G5),
    hexteto(G6),
    hexteto(G7),
    hexteto(G8).

%%R012##
%%20##
letra_r12("a"). 
letra_r12("b"). 
letra_r12("c"). 
letra_r12("d"). 
letra_r12("e").
letra_r12("f"). 
letra_r12("g"). 
letra_r12("h"). 
letra_r12("i"). 
letra_r12("j").
letra_r12("k"). 
letra_r12("l"). 
letra_r12("m"). 
letra_r12("n"). 
letra_r12("o").
letra_r12("p"). 
letra_r12("q"). 
letra_r12("r"). 
letra_r12("s"). 
letra_r12("t").
letra_r12("u"). 
letra_r12("v"). 
letra_r12("w"). 
letra_r12("x"). 
letra_r12("y").
letra_r12("z").
letra_r12("A"). 
letra_r12("B"). 
letra_r12("C"). 
letra_r12("D"). 
letra_r12("E").
letra_r12("F"). 
letra_r12("G"). 
letra_r12("H"). 
letra_r12("I"). 
letra_r12("J").
letra_r12("K"). 
letra_r12("L"). 
letra_r12("M"). 
letra_r12("N"). 
letra_r12("O").
letra_r12("P"). 
letra_r12("Q"). 
letra_r12("R"). 
letra_r12("S"). 
letra_r12("T").
letra_r12("U"). 
letra_r12("V"). 
letra_r12("W"). 
letra_r12("X"). 
letra_r12("Y").
letra_r12("Z").

inicio_php("_").
inicio_php(C) :- letra_r12(C).

resto_php_char("_").
resto_php_char(C) :- letra_r12(C).
resto_php_char(C) :- is_digit(C).

resto_php([C]) :- resto_php_char(C).
resto_php([C|R]) :- resto_php_char(C), resto_php(R).

php_var_l(["$", Inicio]) :- inicio_php(Inicio).
php_var_l(["$", Inicio|R]) :- inicio_php(Inicio), resto_php(R).

php_var(Cadena) :-
    string_to_liststring(Cadena, L),
    php_var_l(L).

%%R013##
%%20##
hex_r13("a"). 
hex_r13("b"). 
hex_r13("c"). 
hex_r13("d"). 
hex_r13("e"). 
hex_r13("f").
hex_r13("A"). 
hex_r13("B"). 
hex_r13("C"). 
hex_r13("D"). 
hex_r13("E"). 
hex_r13("F").
hex_r13(N) :- is_digit(N).

octeto_mac(Cadena) :-
    string_to_liststring(Cadena, [H1, H2]),
    hex_r13(H1),
    hex_r13(H2).

mac_ad(Cadena) :-
    split_string(Cadena, ":", "", [O1,O2,O3,O4,O5,O6]),
    octeto_mac(O1),
    octeto_mac(O2),
    octeto_mac(O3),
    octeto_mac(O4),
    octeto_mac(O5),
    octeto_mac(O6).
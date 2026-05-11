campeon(
    nombre(karma),
    posicion([supp]),
    clase(enchanter)
).

campeon(
    nombre(lulu),
    posicion([supp]),
    clase(enchanter)
).
campeon(
    nombre(seraphine),
    posicion([supp]),
    clase(enchanter)
).

campeon(
    nombre(bardo),
    posicion([supp]),
    clase(catcher)
).

campeon(
    nombre(neeko),
    posicion([supp]),
    clase(catcher)
).

campeon(
    nombre(pyke),
    posicion([supp]),
    clase(catcher)
).

campeon(
    nombre(yorick),
    posicion([top]),
    clase(juggernaut)
).

campeon(
    nombre(skarner),
    posicion([top,jg,supp]),
    clase(juggernaut)
).

campeon(
    nombre(mundo),
    posicion([jg]),
    clase(juggernaut)
).

campeon(
    nombre(pantheon),
    posicion([jg]),
    clase(diver)
).

campeon(
    nombre(renekton),
    posicion([top]),
    clase(diver)
).

campeon(
    nombre(ambessa),
    posicion([jg,top]),
    clase(diver)
).

campeon(
    nombre(orianna),
    posicion([mid]),
    clase(burst)
).

campeon(
    nombre(aurora),
    posicion([mid,top]),
    clase(burst)
).

campeon(
    nombre(annie),
    posicion([mid]),
    clase(burst)
).

campeon(
    nombre(ryze),
    posicion([mid,top]),
    clase(battlemage)
).

campeon(
    nombre(anivia),
    posicion([mid,top,supp]),
    clase(battlemage)
).

campeon(
    nombre(rumble),
    posicion([top]),
    clase(battlemage)
).

campeon(
    nombre(jayce),
    posicion([top,mid]),
    clase(artillery)
).

campeon(
    nombre(mel),
    posicion([mid,adc]),
    clase(artillery)
).

campeon(
    nombre(ziggs),
    posicion([adc,mid]),
    clase(artillery)
).

campeon(
    nombre(ashe),
    posicion([adc]),
    clase(marksmen)
).

campeon(
    nombre(caitlyn),
    posicion([adc]),
    clase(marksmen)
).

campeon(
    nombre(ezreal),
    posicion([adc]),
    clase(marksmen)
).

campeon(
    nombre(yunara),
    posicion([adc]),
    clase(marksmen)
).

campeon(
    nombre(varus),
    posicion([adc]),
    clase(marksmen)
).

campeon(
    nombre(akali),
    posicion([mid]),
    clase(assasin)
).

campeon(
    nombre(nafaari),
    posicion([jg]),
    clase(assasin)
).

campeon(
    nombre(nocturne),
    posicion([jg]),
    clase(assasin)
).

campeon(
    nombre(gwen),
    posicion([top]),
    clase(duelist)
).

campeon(
    nombre(jax),
    posicion([top]),
    clase(duelist)
).

campeon(
    nombre(ksante),
    posicion([top]),
    clase(duelist)
).

campeon(
    nombre(ornn),
    posicion([top]),
    clase(vanguard)
).

campeon(
    nombre(sion),
    posicion([top]),
    clase(vanguard)
).

campeon(
    nombre(alistar),
    posicion([supp]),
    clase(vanguard)
).

campeon(
    nombre(braum),
    posicion([supp]),
    clase(warden)
).

campeon(
    nombre(poppy),
    posicion([supp,jg,top]),
    clase(warden)
).

campeon(
    nombre(shen),
    posicion([top,jg,supp]),
    clase(warden)
).


composicion_tf(Campeon) :- 
campeon(nombre(Campeon),_,clase(warden)); 
campeon(nombre(Campeon),_,clase(vanguard));
campeon(nombre(Campeon),_,clase(battlemage));
campeon(nombre(Campeon),_,clase(enchanter));
campeon(nombre(Campeon),_,clase(juggernaut));
campeon(nombre(Campeon),_,clase(marksmen)).

composicion_cazadas(Campeon) :- 
campeon(nombre(Campeon),_,clase(assasin)); 
campeon(nombre(Campeon),_,clase(burst));
campeon(nombre(Campeon),_,clase(catcher));
campeon(nombre(Campeon),_,clase(diver));
campeon(nombre(Campeon),_,clase(marksmen)).

composicion_asedio(Campeon) :- 
campeon(nombre(Campeon),_,clase(warden)); 
campeon(nombre(Campeon),_,clase(duelist));
campeon(nombre(Campeon),_,clase(artillery));
campeon(nombre(Campeon),_,clase(enchanter));
campeon(nombre(Campeon),_,clase(marksmen)).

hay_tf(Lista, Npick) :-
    findall(C,
        ( member(C, Lista),
          composicion_tf(C)
        ),
        Resultado),
    length(Resultado, Cantidad),
    Cantidad >= Npick.

hay_cazadas(Lista, Npick) :-
    findall(C,
        ( member(C, Lista),
          composicion_cazadas(C)
        ),
        Resultado),
    length(Resultado, Cantidad),
    Cantidad >= Npick.

hay_asedio(Lista, Npick) :-
    findall(C,
        ( member(C, Lista),
          composicion_asedio(C)
        ),
        Resultado),
    length(Resultado, Cantidad),
    Cantidad >= Npick.

pick(Lista, Recomendacion, Npick) :- 
(hay_tf(Lista,Npick),composicion_tf(Recomendacion));
(hay_cazadas(Lista,Npick),composicion_cazadas(Recomendacion));
(hay_asedio(Lista,Npick),composicion_asedio(Recomendacion)).



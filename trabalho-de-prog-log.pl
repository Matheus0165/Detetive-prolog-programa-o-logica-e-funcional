%  O ROUBO NO IFC
:- dynamic alibi/1.
:- dynamic pista_revelada/1.

suspeito(zack_gomes).
suspeito(eduardo_fritsch).
suspeito(gilberto_ribeiro).

esta_em(zack_gomes, sala_professores_informatica).
esta_em(eduardo_fritsch, janelao).
esta_em(gilberto_ribeiro, sala_atendimento).


arma_local(chave_3d, sala_impressora_3d).
arma_local(abridor_tinkercad, sala_professores_informatica).
arma_local(broche_cartas, janelao).


crime_local(sala_professores_informatica).

inocente(X) :- 
    suspeito(X),
    alibi(X).

inocente(X) :- 
    suspeito(X),
    crime_local(C),
    esta_em(X, L),
    L \= C.

culpado(X) :- 
    suspeito(X),
    \+ inocente(X).

arma_do_crime(A) :- 
    arma_local(A, C),
    crime_local(C).

% --- PISTAS ---

revelar_pista(1) :-
    \+ pista_revelada(1), !,
    assertz(pista_revelada(1)),
    assertz(alibi(gilberto_ribeiro)),
    write('PISTA 1: Um professor confirma que Gilberto estava em'), nl,
    write('         atendimento revisando seu trabalho de'), nl,
    write('         programacao logica e funcional no bloco pedagogico.'), nl.

revelar_pista(3) :-
    \+ pista_revelada(3), !,
    assertz(pista_revelada(3)),
    assertz(alibi(eduardo_fritsch)),
    write('PISTA 2: Lucas Duarte e Victor BigHause falaram que Eduardo estava'), nl,
    write('         jogando baralho no janelao durante o ocorrido.'), nl.

revelar_pista(2) :-
    \+ pista_revelada(2), !,
    assertz(pista_revelada(2)),
    write('PISTA 3: O abridor de portas encontrado escondido na mesa'), nl,
    write('         da sala da impressora carrega a assinatura'), nl,
    write('         "Made in Tinkercad". So alguem com experiencia'), nl,
    write('         em copiar e colar ferramentas poderia ter feito isso.'), nl.

revelar_pista(_) :- 
    write('Pista ja revelada ou inexistente.'), nl.


iniciar :-
    resetar_silencioso,
    write(' DETETIVE: O ROUBO NO IFC '), nl,
    nl,
    write('Houve um roubo no Instituto Federal Catarinense.'), nl,
    write('O codigo fonte legado em Jython desapareceu misteriosamente.'), nl,
    write('Todos os professores e desenvolvedores ficaram apavorados,'), nl,
    write('pois o codigo era tao perfeito que seria quase impossivel'), nl,
    write('refaze-lo com tanta perfeicao.'), nl,
    nl,
    write('Descubra: quem foi o ladrao que pegou o codigo do IFC.'), nl,
    nl,
    ajuda,
    !.

status :-
    write('-- Suspeitos restantes: --'), nl,
    findall(X, culpado(X), ListaCulpados),
    sort(ListaCulpados, Culpados),
    (
        Culpados = []
    ->  write('  Nenhum suspeito restante.'), nl
    ;   forall(member(X, Culpados), (write('  [?] '), write(X), nl))
    ),
    nl,
    write('-- Descartados: --'), nl,
    findall(Y, inocente(Y), ListaInocentes),
    sort(ListaInocentes, Inocentes),
    (
        Inocentes = []
    ->  write('  Nenhum suspeito descartado ainda.'), nl
    ;   forall(member(Y, Inocentes), (write('  [x] '), write(Y), nl))
    ),
    !.

armas :-
    write('-- Ferramentas e seus locais: --'), nl,
    forall(
        arma_local(A, L), 
        (write('  '), write(A), write(' -> '), write(L), nl)
    ),
    !.

acusar(S) :-
    (
        \+ suspeito(S)
    ->  write('Esse nome nao esta na lista de suspeitos.'), nl

    ;   culpado(S)
    ->  arma_do_crime(A),
        crime_local(L),
        write('CORRETO! Caso encerrado!'), nl,
        write('Culpado:    '), write(S), nl,
        write('Ferramenta: '), write(A), nl,
        write('Local:      '), write(L), nl

    ;   write('ERRADO! Esse suspeito e inocente.'), nl
    ),
    !.

ajuda :-
    write(' COMANDOS '), nl,
    write('  iniciar.             -> narrativa do caso'), nl,
    write('  ajuda.               -> lista de comandos'), nl,
    write('  status.              -> suspeitos e descartados'), nl,
    write('  armas.               -> ferramentas e onde foram achadas'), nl,
    write('  revelar_pista(1).    -> primeira pista'), nl,
    write('  revelar_pista(2).    -> segunda pista'), nl,
    write('  revelar_pista(3).    -> terceira pista'), nl,
    write('  acusar(nome).        -> acusacao final'), nl,
    write('  resetar.             -> limpa as pistas reveladas'), nl,
    !.


resetar_silencioso :-
    retractall(alibi(_)),
    retractall(pista_revelada(_)).

resetar :-
    resetar_silencioso,
    write('Jogo resetado.'), nl,
    !.
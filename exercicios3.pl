% ==========================================
% PREDICADOS AUXILIARES
% ==========================================

% ao_lado(X, Y, Lista)
% Verdadeiro se X e Y são vizinhos na lista (qualquer ordem).
ao_lado(X, Y, Lista) :- nextto(X, Y, Lista).
ao_lado(X, Y, Lista) :- nextto(Y, X, Lista).

% a_esquerda_de(X, Y, Lista)
% Verdadeiro se X aparece em algum lugar à esquerda de Y na lista.
a_esquerda_de(X, Y, [X|Resto]) :- member(Y, Resto).
a_esquerda_de(X, Y, [_|Resto]) :- a_esquerda_de(X, Y, Resto).

% exatamente_a_esquerda(X, Y, Lista)
% Verdadeiro se X está imediatamente antes de Y na lista.
exatamente_a_esquerda(X, Y, Lista) :- nextto(X, Y, Lista).

% exatamente_a_direita(X, Y, Lista)
% Verdadeiro se X está imediatamente depois de Y na lista.
% Dica: é o mesmo que Y estar exatamente à esquerda de X!
exatamente_a_direita(X, Y, Lista) :- nextto(Y, X, Lista).


% ==========================================
% SOLVE
% ==========================================
% pessoa(Nome, Animal, Bebida)
% A lista Pessoas representa as 4 posições, da esquerda para a direita.
%
% Regras:
% 1. Ana mora na segunda posição.
% 2. Quem tem tartaruga bebe chá.
% 3. Pedro mora em uma das pontas.
% 4. Quem bebe café está exatamente à direita de quem tem gato.
% 5. Sofia não bebe leite.
% 6. O dono do peixe está em algum lugar à esquerda de quem bebe suco.
% 7. Carlos está ao lado de quem tem cachorro.
% 8. Quem bebe leite está na quarta posição.

solve(Pessoas) :-
    Pessoas = [
        pessoa(N1, A1, B1),   % posição 1
        pessoa(N2, A2, B2),   % posição 2
        pessoa(N3, A3, B3),   % posição 3
        pessoa(N4, A4, B4)    % posição 4
    ],

    permutation([ana, carlos, pedro, sofia], [N1, N2, N3, N4]),
    permutation([cachorro, gato, peixe, tartaruga], [A1, A2, A3, A4]),
    permutation([cafe, cha, leite, suco], [B1, B2, B3, B4]),

    % Regra 1: padrão de lista — ana está na segunda posição.
    Pessoas = [_, pessoa(ana, _, _), _, _ | _],

    % Regra 2: member/2 — quem tem tartaruga bebe chá.
    member(pessoa(_, tartaruga, cha), Pessoas),

    % Regra 3: pedro está em uma das pontas (posição 1 ou 4).
    % Dica: duas cláusulas com ; (ou) ou duas linhas separadas com member
    (Pessoas = [pessoa(pedro, _, _), _, _, _ | _] ; Pessoas = [_, _, _, pessoa(pedro, _, _) | _]),

    % Regra 4: exatamente_a_direita/3 — café está imediatamente depois de gato.
    exatamente_a_direita(pessoa(_, _, cafe), pessoa(_, gato, _), Pessoas).

    % Regra 5: \+ (não) — sofia não bebe leite.
    % member(pessoa(sofia, _, Bebida), Pessoas),
    Bebida \= leite,


    % % Regra 6: a_esquerda_de/3 — peixe aparece antes de suco. - O dono do peixe está em algum lugar à esquerda de quem bebe suco.
    % a_esquerda_de(pessoa(_, peixe, _), pessoa(_, _, suco), Pessoas),

    % % Regra 7: ao_lado/3 — carlos está ao lado de quem tem cachorro.
    % ao_lado(pessoa(carlos, _, _), pessoa(_, cachorro, _), Pessoas),

    % % Regra 8: padrão de lista — quem bebe leite está na quarta posição.
    % Pessoas = [_, _, _, pessoa(_, _, leite)].


% ==========================================
% MAIN
% ==========================================
main :-
    solve(Pessoas),
    write(Pessoas), nl.

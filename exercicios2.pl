% ==========================================
% PREDICADOS AUXILIARES
% ==========================================

% ao_lado(X, Y, Lista)
% Verdadeiro se X e Y são vizinhos na lista (qualquer ordem).
% nextto/3 é built-in do SWI-Prolog: verifica se X vem imediatamente antes de Y.
ao_lado(X, Y, Lista) :- nextto(X, Y, Lista).  % X antes de Y
ao_lado(X, Y, Lista) :- nextto(Y, X, Lista).  % Y antes de X

% a_esquerda_de(X, Y, Lista)
% Verdadeiro se X aparece em algum lugar à esquerda de Y na lista.
% Cláusula 1: X é o primeiro elemento — verifica se Y está em algum lugar no Resto.
a_esquerda_de(X, Y, [X|Resto]) :- member(Y, Resto).
% Cláusula 2: X não é o primeiro — descasca a cabeça e tenta recursivamente no Resto.
a_esquerda_de(X, Y, [_|Resto]) :- a_esquerda_de(X, Y, Resto).

% exatamente_a_esquerda(X, Y, Lista)
% Verdadeiro se X está imediatamente antes de Y na lista.
% nextto/3 já faz exatamente isso.
exatamente_a_esquerda(X, Y, Lista) :- nextto(X, Y, Lista).


% ==========================================
% SOLVE
% ==========================================
% pessoa(Nome, Cor, Esporte)
% A lista Pessoas representa as 4 posições, da esquerda para a direita.
%
% Regras:
% 1. Bia está na primeira posição.
% 2. Quem gosta de azul gosta de natação.
% 3. Leo está ao lado de quem gosta de tênis.
% 4. A cor verde está exatamente à esquerda de vermelho.
% 5. Rafa gosta de vôlei.
% 6. Quem gosta de futebol está em algum lugar à esquerda de quem gosta de azul.

solve(Pessoas) :-
    % Define a estrutura: lista de 4 pessoas, cada uma com Nome, Cor e Esporte.
    Pessoas = [
        pessoa(N1, C1, E1),   % posição 1
        pessoa(N2, C2, E2),   % posição 2
        pessoa(N3, C3, E3),   % posição 3
        pessoa(N4, C4, E4)    % posição 4
    ],

    % permutation/2 gera todas as ordens possíveis dos atributos.
    % O Prolog vai tentar cada combinação e as regras abaixo vão eliminar as inválidas.
    permutation([bia, leo, mel, rafa],           [N1, N2, N3, N4]),
    permutation([amarelo, azul, verde, vermelho], [C1, C2, C3, C4]),
    permutation([futebol, natacao, tenis, volei], [E1, E2, E3, E4]),

    % Regra 1: padrão de lista — o 1º elemento da lista deve ser pessoa(bia, _, _).
    Pessoas = [pessoa(bia, _, _) | _],

    % Regra 2: member/2 — existe na lista alguém com azul E natação ao mesmo tempo.
    member(pessoa(_, azul, natacao), Pessoas),

    % Regra 3: ao_lado/3 — leo está adjacente a quem tem tênis (qualquer ordem).
    ao_lado(pessoa(leo, _, _), pessoa(_, _, tenis), Pessoas),

    % Regra 4: exatamente_a_esquerda/3 — verde está imediatamente antes de vermelho.
    exatamente_a_esquerda(pessoa(_, verde, _), pessoa(_, vermelho, _), Pessoas),

    % Regra 5: member/2 — existe na lista rafa com vôlei.
    member(pessoa(rafa, _, volei), Pessoas),

    % Regra 6: a_esquerda_de/3 — quem tem futebol aparece antes de quem tem azul.
    a_esquerda_de(pessoa(_, _, futebol), pessoa(_, azul, _), Pessoas).


% ==========================================
% MAIN
% ==========================================
% Chama solve/1 e imprime a solução encontrada.
main :-
    solve(Pessoas),
    write(Pessoas), nl.
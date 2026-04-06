% ==========================================
% Exercício 4 — Estrutura igual ao trabalho
% ==========================================
% Três amigos (Ana, Bruno, Carlos) sentam em posições 1 a 3.
% Cada um tem uma cor favorita (azul, verde, vermelho)
% e uma fruta favorita (banana, maçã, uva).
%
% Regras:
% 1. Ana está na primeira posição.
% 2. Quem gosta de verde gosta de uva.
% 3. Bruno está ao lado de quem gosta de maçã.
% 4. Quem gosta de vermelho está exatamente à esquerda de quem gosta de banana.
% 5. Carlos não gosta de azul.

% ==========================================
% FATOS — Domínios
% ==========================================

% Complete os fatos de domínio aqui:
nome(ana).
% ???

cor(azul).
% ???

fruta(banana).
% ???


% ==========================================
% AUXILIARES
% ==========================================

alldifferent([]).
alldifferent([H|T]) :-
    \+ member(H, T),
    alldifferent(T).

ao_lado(X, Y, Lista) :- nextto(X, Y, Lista).
ao_lado(X, Y, Lista) :- nextto(Y, X, Lista).

exatamente_a_esquerda(X, Y, Lista) :- nextto(X, Y, Lista).


% ==========================================
% MODELO
% ==========================================
% Cada posição é uma tupla: (Nome, Cor, Fruta)

modelo([
    (No1, Co1, Fr1),   % posição 1
    (No2, Co2, Fr2),   % posição 2
    (No3, Co3, Fr3)    % posição 3
]) :-

    % Cada variável recebe um valor do domínio
    nome(No1), nome(No2), nome(No3),
    cor(Co1),  cor(Co2),  cor(Co3),
    fruta(Fr1), fruta(Fr2), fruta(Fr3),

    % Todos os valores de cada categoria são distintos
    alldifferent([No1, No2, No3]),
    alldifferent([Co1, Co2, Co3]),
    alldifferent([Fr1, Fr2, Fr3]),

    % Regra 1: Ana está na primeira posição.
    No1 == ana,

    % Regra 2: Quem gosta de verde gosta de uva.
    % ???

    % Regra 3: Bruno está ao lado de quem gosta de maçã.
    % ???

    % Regra 4: Quem gosta de vermelho está exatamente à esquerda de quem gosta de banana.
    % ???

    % Regra 5: Carlos não gosta de azul.
    % ???
    true.


% ==========================================
% MAIN
% ==========================================
main :-
    modelo(Lista),
    write(Lista), nl.

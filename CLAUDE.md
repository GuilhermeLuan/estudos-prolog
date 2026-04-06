# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Contexto

Arquivos de estudo de Prolog criados durante aulas para preparar o aluno para um trabalho de lógica em grade (logic grid puzzle) na disciplina de Inteligência Artificial.

## Como rodar

```bash
swipl <arquivo>.pl
```
```prolog
?- main.
```

## Progressão dos exercícios

| Arquivo | Conteúdo | Conceitos |
|---|---|---|
| `exemplo1.pl` | Fatos, regras e consultas básicas | `member`, variáveis, átomos |
| `exercicios1.pl` | 3 pessoas, 2 atributos | `permutation`, `ao_lado`, padrão de lista |
| `exercicios2.pl` | 4 pessoas, 3 atributos | todos os auxiliares, `\+`, comentado para revisão |
| `exercicios3.pl` | 4 pessoas, 3 atributos | `exatamente_a_direita`, `;` com parênteses |
| `exercicios4.pl` | 3 pessoas, 3 atributos | estrutura com tuplas e `alldifferent` — igual ao trabalho |

## Duas abordagens aprendidas

**Abordagem 1 — `permutation`** (exercícios 1, 2, 3)
```prolog
Pessoas = [pessoa(N1,C1), pessoa(N2,C2), ...],
permutation([ana, bruno], [N1, N2]),
member(pessoa(ana, azul), Pessoas).
```

**Abordagem 2 — `alldifferent` com fatos de domínio** (exercício 4 e trabalho)
```prolog
nome(ana). nome(bruno).

modelo([(No1,Co1), (No2,Co2)]) :-
    nome(No1), nome(No2),
    alldifferent([No1, No2]),
    No1 == ana.
```

## Predicados auxiliares

```prolog
% Vizinhos (qualquer ordem)
ao_lado(X, Y, Lista) :- nextto(X, Y, Lista).
ao_lado(X, Y, Lista) :- nextto(Y, X, Lista).

% X em algum lugar à esquerda de Y
a_esquerda_de(X, Y, [X|Resto]) :- member(Y, Resto).
a_esquerda_de(X, Y, [_|Resto]) :- a_esquerda_de(X, Y, Resto).

% X imediatamente antes de Y
exatamente_a_esquerda(X, Y, Lista) :- nextto(X, Y, Lista).

% X imediatamente depois de Y
exatamente_a_direita(X, Y, Lista) :- nextto(Y, X, Lista).

% Todos distintos
alldifferent([]).
alldifferent([H|T]) :- \+ member(H, T), alldifferent(T).
```

## Padrões de regras

```prolog
% Posição fixa
No5 == lenin,

% Em uma das pontas
(No1 == otavio ; No5 == otavio),

% Atributo ligado a atributo (mesma posição)
% "quem tem azul tem natação" — testa todas as posições
(Co1 == azul, Es1 == natacao) ;
(Co2 == azul, Es2 == natacao) ; ...

% Negação
\+ Co1 == azul,

% Ao lado com tuplas
ao_lado((No1,Co1,Fr1), (No2,Co2,Fr2), Lista),
```

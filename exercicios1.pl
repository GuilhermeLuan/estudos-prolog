  % AUXILIARES (já conhece esses)
  ao_lado(X, Y, Lista) :- nextto(X, Y, Lista).
  ao_lado(X, Y, Lista) :- nextto(Y, X, Lista).

  % SOLVE
  solve(Pessoas) :-
      Pessoas = [
          pessoa(N1, A1),   % posição 1
          pessoa(N2, A2),   % posição 2
          pessoa(N3, A3)    % posição 3
      ],
      Pessoas = [_, _, pessoa(carlos, _) | _],
      permutation([ana, bruno, carlos], [N1, N2, N3]),
      permutation([gato, cachorro, peixe], [A1, A2, A3]),
      member(pessoa(ana, Animal), Pessoas), % Regra 2: Ana não tem cachorro
      Animal \= cachorro,
      ao_lado(pessoa(_,peixe), pessoa(_, gato), Pessoas).    


      % Regra 1: Ana não tem o cachorro -- feito
      % Regra 2: Carlos está na terceira posição -- feito
      % Regra 3: Quem tem peixe está ao lado de quem tem gato -- feito

  % MAIN
  main :-
      solve(Pessoas),
      write(Pessoas), nl.
% Definição de Variavel ?

cor(vermelho).
cor(azul).
cor(verde).

% Consultas

gosta(joao, vermelho).
gosta(maria, azul).
gosta(pedro, vermelho).

% O que é isso mesmo?

tem_par(X, Y) :-
    gosta(X, C), % Essa parte seria tem par se X gosta C e se Y gosta de C?
    gosta(Y, C).
%% Your code here

% REPRESENTED BY THESE FACTS:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%     cell(X,Y).         % the cell (X,Y) belongs to the grid
%     area(X,Y,A).       % the cell (X,Y) belongs to area A
%     number(X,Y,N).     % the cell (X,Y) initially contains number N
%     goal(A,G).         % the goal number of area A is number G
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



valid(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,_), X == XX, (X,Y) != (XX,YY).
valid(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,_), Y == YY, (X,Y) != (XX,YY).
covered(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- area(_,_,A), not covered(A).


{ target(X,Y,XX,YY) : valid(X,Y,XX,YY) } = 1 :- number(X,Y,_).

#show target/4.
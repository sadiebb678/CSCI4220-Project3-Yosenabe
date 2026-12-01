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

{ target(X,Y,XX,YY) : valid(X,Y,XX,YY) } = 1 :- number(X,Y,_).

covered(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- area(_,_,A), not covered(A).

path(X,Y,X,CY) :- target(X,Y,X,YY), cell(X,CY), Y <= CY, CY <= YY.
path(X,Y,X,CY) :- target(X,Y,X,YY), cell(X,CY), YY <= CY, CY <= Y.
path(X,Y,CX,Y) :- target(X,Y,XX,Y), cell(CX,Y), X <= CX, CX <= XX.
path(X,Y,CX,Y) :- target(X,Y,XX,Y), cell(CX,Y), XX <= CX, CX <= X.
:- path(X1,Y1,CX,CY), path(X2,Y2,CX,CY), (X1,Y1) != (X2,Y2).

:- goal(A, G), #sum { V, X, Y : number(X, Y, V), target(X, Y, XX, YY), area(XX, YY, A) } != G.

#show target/4.
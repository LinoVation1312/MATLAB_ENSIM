function s=porte(Nt,N,tau);
% function s=porte(Nt,N,tau);
% Nt nombre de points du signal
% N largeur de la porte en nombre de points
% tau retard en nombre de points

if (nargin==2)
	s=[ones(1,N) zeros(1,Nt-N)];
else
	s=[zeros(1,tau) ones(1,N) zeros(1,Nt-N-tau)];
end
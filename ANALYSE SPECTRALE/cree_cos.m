function x=cree_cos(A,f,N,fe,RSB)
% function x=cree_cos(A,f,N,fe)
% Génération d'une onde harmonique  
% avec éventuellement bruit additif 
% A : Amplitude
% f : fréquence de l'onde harmonique
% N : Nombre de points du signal
% fe : Fréquence d'échantillonnage
% RSB : rapport signal sur bruit en dB

t=(0:N-1)/fe;
x=A*cos(2*pi*f*t);

if (nargin>4)
    sigma=A*(10^(-RSB/20))/sqrt(2);
    b=sigma*randn(1,N);
    x=x+b;
end

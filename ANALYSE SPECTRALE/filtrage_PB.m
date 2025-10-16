function [y,b,a]=filtrage_PB(fc,fe,x)
% function [y,b,a]=filtrage_PB(fc,fe,x)
% fc : fréquence de coupure
% fe : fréquence d'échantillonnage
% x : signal d'entrée
% b,a : coefficients du filtre
% y : signal filtré

wn=2*fc/fe;
n=3; % ordre du filtre
[b,a] = butter(n,wn);
y=filter(b,a,x);
close all; clear all;

Nmax = 40;

for ii=1:Nmax

N=10*ii;

A=randn(N);
b=randn(N,1);

%%%%%%%%%%%%  AX=b   %%%%%%%%%%%%%
%%%%%%%%%%%%  LUX=b  %%%%%%%%%%%%%

tsart=tic;

[L,U]=LUDEC(A);
Y=descente(L,b);
X=remontee(U,Y);

tt(ii)=toc(tstart);

end

figure(1)
loglog(10*(1:Nmax),tt)
close all; clear all;

N=10; 
A=randn(N);
U=A;
L=eye(N);

for jj=1:N

    E=eye(N); % identité pour pouvoir choisir la colonne

    E(jj+1:N,jj)=U(jj+1:N,jj)/U(jj,jj); %Premier E (jj=1)

    L=L*E;

    U(jj+1:N,:)=U(jj+1:N,:)-E(jj+1:N,jj)*U(jj,:);
end
function X=LU(A,b)

function X=descente(A,b)

[n,m]=size(A);
X(1)=b(1)/A(1);
S=0

for jj=1:N

    E=eye(N); % identité pour pouvoir choisir la colonne

    E(jj+1:N,jj)=U(jj+1:N,jj)/U(jj,jj); %Premier E (jj=1)

    L=L*E;

    U(jj+1:N,:)=U(jj+1:N,:)-E(jj+1:N,jj)*U(jj,:);
end

for i=2:n
    for j=1:i-1
        S=S+A(i,j)*X(j));
    end
        X(i)=(b(i)-S)/A(i,i);
end


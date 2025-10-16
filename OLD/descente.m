function X=descente(A,b)

[n,m]=size(A);
X(1)=b(1)/A(1);
S=0



for i=2:n
    for j=1:i-1
        S=S+A(i,j)*X(j);
    end
        X(i)=(b(i)-S)/A(i,i);
end
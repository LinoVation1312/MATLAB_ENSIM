function X=remontee(A,b)

[n,m]=size(A);
X(n)=b(n)/A(n,n);

S=0;

for i=n-1:-1:1
        S=A(i,i+1:n)*X(i+1:n).';
        X(i)=(b(i)-S)/A(i,i);
end
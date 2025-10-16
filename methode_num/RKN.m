function[x,y,err]=RKN(f,y0,xmax,h,p)


n=xmax/h;
y=zeros(n,1);
x=(0:n-1)*h;
y(1)=y0;

% k=zeros(p,1);
% R=zeros(p,1);
% c=zeros(p,1);
% a=zeros(p,p);
err=zeros(n,1);
test=zeros(n,1);

a=[0 0 0 0; 0.5 0 0 0; 0 0.5 0 0; 0 0 1 0];
% a=at.';

c=[0 0.5 0.5 1];

R=[1/6 1/3 1/3 1/6];

err(1)=0;


%loop pour avoir chaque incrément

for i=1:n-1

delta=0;
k=zeros(p,1);
    
    for j=1:p %loop pour calculer c_i
        dy =0;
        for z=1:j-1 %loop pour calculer a_i,j

            dy=a(j,z)*k(z)+ dy;

        end

        k(j)=h*f(x(i)+c(j)*h,y(i)+dy);
         
        delta=delta+R(j)*k(j);

    end

    y(i+1)=y(i)+delta;
    
    test(i+1)=exp(-sin(x(i+1)));
    err(i+1)=abs((test(i+1)-y(i+1))/test(i+1));

end
    

end

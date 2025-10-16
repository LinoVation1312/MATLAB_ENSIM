function[x,y,err]=RK1(f,y0,xmax,h)


n=xmax/h;
y=zeros(n,1);
x=(0:n-1)*h;
y(1)=y0;

err(1)=0;

for i=1:n-1
    y(i+1)=y(i)+h*f(x(i),y(i));
    err(i+1)=abs((exp(-sin(x(i+1)))-y(i+1))/(exp(-sin(x(i+1)))));

end
end


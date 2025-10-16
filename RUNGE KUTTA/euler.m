function [t,y]=euler(f,t0,y0,tmax,n)
h=(tmax-t0)/n;
t=linspace(t0,tmax,n+1);
y=zeros(1,n+1);
y(1)=y0;

for i=1:n
    y(i+1)=y(i)+h*f(t(i),y(i));
end
end
function [t,y]=RK4(f,t0,y0,tmax,n)
h=(tmax-t0)/n;
t=linspace(t0,tmax,n+1);
y=zeros(1,n+1);
y(1)=y0;
for i = 1:n
    k1=h*f(t(i), y(i));
    k2=h*f(t(i)+0.5*h,y(i)+0.5*k1);
    k3=h*f(t(i)+0.5*h,y(i)+0.5*k2);
    k4=h*f(t(i)+h,y(i)+k3);
    y(i+1)=y(i)+(1/6)*(k1 + 2*k2 + 2*k3 + k4);
end
end
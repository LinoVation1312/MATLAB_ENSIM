clear
close all

N=60;
h=0.1
x=(0:N-1)*h;

% y=(1/2)*exp(-2.*x)+1/2;
y=exp(-sin(x));
plot(x,y)
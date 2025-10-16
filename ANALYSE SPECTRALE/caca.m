close all
N=2^10;
fe=1e2;
t=(-N/2:N/2)/fe;
T=1;
s=rectpuls(t,T);

x=T-abs(t)

plot(t,x)


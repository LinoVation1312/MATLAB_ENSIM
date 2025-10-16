clc
clear
close all
f=@(t,y)-y+t+1;

%conditions initiales

t0=0; y0=1; 
tmax=500;
n = 500;

[t_euler, y_euler] = euler(f, t0, y0, tmax, n);
[t_rk2, y_rk2]=RK2(f,t0,y0,tmax,n);
[t_rk4,y_rk4]=RK4(f,t0,y0,tmax,n);



%plot des résultats

figure;
plot(t_euler,y_euler,'-x',t_rk2,y_rk2,'-o',t_rk4,y_rk4,'-o');
legend('Euler','RK2','RK4');
xlabel('t');
ylabel('y');
title('Comparaison des méthodes numériques avec la solution exacte');
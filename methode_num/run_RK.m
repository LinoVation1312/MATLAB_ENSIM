clearvars
close all
clc

y0=1                                ;
h1=1e-1                             ;
h2=5e-2                             ;
h3=2e-1                             ;
a=-2                                ;
b=1                                 ;
xmax=6                              ;


f1=@(x,y)(-y*cos(x))                ;
f2=@(x,y)(a*y+b)                    ;

[u,w,err1]=RK1(f1,y0,xmax,h1)       ; % RK1
[u1,w1,err4]=RKN(f1,y0,xmax,h1,4)   ; % RK4

% % % % % figure 1 eq 1

% figure;
% subplot(2,1,1);
% plot(u1,w1,u,w,u1,exp(-sin(u1)));
% xlabel("x");
% ylabel("y");
% title("Approximation de f(x) avec la méthode de Runge-Kutta");
% legend("RK1", "RK2", "RK4",location="northwest");
% 
% subplot(2,1,2);
% plot(u1,err4);
% xlabel("x");
% ylabel("y");
% title("Erreur relative avec la solution anayltique");
% legend("RK4",location="northwest");


% % % % % comparer avec les rk1, et rk4 avec différents pas

[x0,y00,err0]=RK1(f1,y0,xmax,h1); %rk1

[xn,yn,errn]=RKN(f1,y0,xmax,h1,4)   ;
[x1,y1,err11]=RKN(f1,y0,xmax,h2,4)  ;
[x2,y2,err2]=RKN(f1,y0,xmax,h3,4)   ;

% % % % % 

figure('Numbertitle','off','Name','runge kutta ordre 4')
set(gcf,'Color',[1 0.9 1])

subplot(211)
plot(xn,yn,x1,y1,x2,y2,LineWidth=1.2)
set(gca,'linewidth',1.4,'FontName','avenir','FontSize',11)
xlabel("x")         
ylabel("y")                        
legend("RK1", "RK2", "RK4",location="northwest")
title("Approximation de f(x) avec la méthode de Runge-Kutta")
box on , grid on

subplot(212)
plot(xn,errn,x1,err11,x2,err2,LineWidth=1.2)
set(gca,'linewidth',1.4,'FontName','avenir','FontSize',11)
xlabel("x");
ylabel("y");
legend("h=0.1", "h=0.05", "h=0.2",Location='northwest')
title("Erreur relative avec la solution anayltique")
ylim([0 0.5e-5])
box on , grid on


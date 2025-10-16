clear all
close all

M=4; %M points de coordonnées
m=linspace(1,M,M); %
Niter_max=2^6;
eps0=1e-4;

xm=[2.01 1+sqrt(2)/2 1.01 1-sqrt(2)/2].';
ym=[0.98 1+sqrt(2)/2 2.05 1+sqrt(2)/2].';

xx=[1.1 1 0.9].'; % xc ; yc & r initiaux
alpha=0.1;


%%%% xn+1 = xn + alpha*delta
%%%%

niter=1;


while (niter<Niter_max)

for m = 1:4

F(m,1)=((xm(m,1)-xx(1,1)).^2+(ym(m,1)-xx(2,1)).^2).^0.5-xx(3);

for i=1:3

J(m,1)=(xm(m,1)-xx(1,1)).*((xm(m,1)-xx(1,1)).^2+(ym(m,1)-xx(2).^2)).^-0.5;
J(m,2)=(ym(m,1)-xx(2,1)).*((xm(m,1)-xx(1,1)).^2+(ym(m,1)-xx(2).^2)).^-0.5;
J(m,3)=-1;

end
end
delta=J\F;

xx=xx+alpha*delta;
niter=niter+1;


theta0=(0 :2*pi/100: 2*pi);

cos_=xx(3)*cos(theta0)+xx(1);
sin_=xx(3)*sin(theta0)+xx(2);

plot(cos_,sin_)
hold on

% Ajout des points sur le même graphe
plot(xm, ym, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

% Étiquettes
xlabel('x');
ylabel('y');
title('Tracé de la courbe et des 4 points');
end

xx

theta0=(0 :2*pi/100: 2*pi);

cos_=xx(3)*cos(theta0)+xx(1);
sin_=xx(3)*sin(theta0)+xx(2);


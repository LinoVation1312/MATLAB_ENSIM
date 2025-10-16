% function [x0m,x1m,it]=steepest_descent(x00,x11,esp0)

x0min=0 ; x0max=10                                  ;
x1min=-5; x1max=5                                   ;
N=2^7                                               ;
h=(x0max-x0min)/N                                   ;

x0=x0min:h:x0max                                    ;                            
x1=x1min:h:x1max                                    ;                  

Parametres('f1')                                    ;

it=1;

y=f('f1',x0,x1)                                     ;


figure                                              ;
set(gcf, 'Color', 'y')                              ;
surfl(x0,x1,y)
colorbar
shading flat

eps0=1e-4                                           ;

alpha=0.3;
% x0m(it)=4.5; x1m(it)=0.5;

itmax=2^20;
x0m     = zeros(1, itmax);
x1m     = zeros(1, itmax);
delta   = zeros(itmax, 2);

while (norm( delta(it,:) )>eps0) && (it<itmax+1)

    delta(it,:)=-Gradient('f1',x0m(it),x1m(it))        ;

    x0m(it+1)=x0m(it)+alpha*delta(it,1)                ;
    x1m(it+1)=x1m(it)+alpha*delta(it,2)                ;

    it=it+1;

end

x0m = x0m(1:it);
x1m = x1m(1:it);

funk = f('f1', x0m, x1m);
funk=funk(1:it);

figure;
set(gcf,'Color','y');
plot(funk);
colorbar; shading flat;


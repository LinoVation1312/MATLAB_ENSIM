clear all ; close all ; clc ; clf 
x0min=0 ; x0max=10                      ;
x1min=-5; x1max=5                       ;
N=2^7                                   ;
h=(x0max-x0min)/N                       ;

x0=x0min:h:x0max                        ;                            
x1=x1min:h:x1max                        ;                  

Parametres('f1')                        ;

y=f('f1',x0,x1)                         ;


figure                                  ;
set(gcf, 'Color', 'y');
surfl(x0,x1,y)
colorbar
shading flat
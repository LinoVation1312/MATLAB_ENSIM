function [grad_y] = Gradient(fonc,x1,x2)

switch fonc
    case 'f1'
        global c1 c2 s a b
        grad_y(1) = a*cos(a*x1+b*x2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2))...
            + sin(a*x1+b*x2)*((-x1+c1)/s^2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2));
        grad_y(2) = b*cos(a*x1+b*x2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2))...
            + sin(a*x1+b*x2)*((-x2+c2)/s^2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2));
    case 'f2'
        global c1 c2 s
        grad_y = [0 0];
        for ni = 1:length(c1)
            grad_y(1) =  grad_y(1) ...
                - ((-x1+c1(ni))/s^2)*exp(-((x1-c1(ni))^2 + (x2-c2(ni))^2)/(2*s^2));
            grad_y(2) =  grad_y(2) ...
                - ((-x2+c2(ni))/s^2)*exp(-((x1-c1(ni))^2 + (x2-c2(ni))^2)/(2*s^2));
        end
    case 'f3'
        global c1 c2 s a b
        grad_y(1) = a*cos(a*x1+b*x2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2))...
            + sin(a*x1+b*x2)*((-x1+c1)/s^2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2));
        grad_y(2) = b*cos(a*x1+b*x2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2))...
            + sin(a*x1+b*x2)*((-x2+c2)/s^2)*exp(-((x1-c1)^2+(x2-c2)^2)/(2*s^2));
end
end
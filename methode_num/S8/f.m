function [y] = f(fonc,x1,x2)

switch fonc
    case 'f1'
        global c1 c2 s a b
        for xi = 1:length(x1)
            for yi = 1:length(x2)
                y(yi,xi) =   sin(a*x1(xi)+b*x2(yi))...
                    * exp(-((x1(xi)-c1)^2 + (x2(yi)-c2)^2)/(2*s^2));
            end
        end
    case 'f2'
        global c1 c2 s
        y = zeros(length(x2),length(x1));
        for ni = 1:length(c1)
            for xi = 1:length(x1)
                for yi = 1:length(x2)
                    y(yi,xi) =   y(yi,xi) ...
                        - exp(-((x1(xi)-c1(ni))^2 + (x2(yi)-c2(ni))^2)/(2*s^2));
                end
            end
        end
    case 'f3'
        global c1 c2 s a b
        for xi = 1:length(x1)
            for yi = 1:length(x2)
                y(yi,xi) =   cos(a*x1(xi)+b*x2(yi))...
                    * exp(-((x1(xi)-c1)^2 + (x2(yi)-c2)^2)/(2*s^2));
            end
        end
end
end
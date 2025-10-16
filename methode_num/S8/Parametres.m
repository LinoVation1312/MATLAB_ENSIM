function [] = Parametres(fonc)

switch fonc
    case 'f1'
        global c1 c2 s a b
        c1 = 5 ;
        c2 = 0 ;
        s  = 2 ;
        a  = 2 ;
        b  = 0 ;
    case 'f2'
        global c1 c2 s
        c1 = [ 1 2 3  4 5  6 7 8] ;
        c2 = [-2 1 4 -1 1 -3 2 2] ;
        s  = 1;
    case 'f3'
        global c1 c2 s a b
        c1 = 5 ;
        c2 = 1 ;
        s  = 3 ;
        a  = 2 ;
        b  = 1 ;
end
end
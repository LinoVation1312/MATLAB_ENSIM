function x = dirac_approx(n, epsilon)
    % x : vecteur d'entrées
    % epsilon : largeur de l'impulsion (petit nombre pour que l'impulsion soit très étroite)

    % On génère une impulsion de Dirac approximée
    x = zeros(size(n)); % Initialise la sortie avec des zérosn
    x(abs(n) < epsilon) = 1 / (2 * epsilon); % Approximation de la fonction de Dirac
end

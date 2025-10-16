function X = ResolutionCholesky(A, Y)
    % Vérifier si A est symétrique
    if ~isequal(A, A')
        error('La matrice doit être symétrique.');
    end

    % Vérifier si A est définie positive
    if any(eig(A) <= 0)
        error('La matrice doit être définie positive.');
    end

    % Factorisation de Cholesky
    B = Cholesky(A);

    % Résolution du système B' * U = Y en utilisant la substitution arrière
    U = SubstitutionArriere(B', Y);

    % Résolution du système B * X = U en utilisant la substitution avant
    X = SubstitutionAvant(B, U);
end

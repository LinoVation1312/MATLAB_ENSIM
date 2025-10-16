function DE_numint()
    % Paramètres de l'intégration numérique
    x0 = 0;       % x initial
    xf = 3;       % x final
    y0 = 1;       % Condition initiale
    h = 0.1;      % Pas de x

    % Vecteurs pour stocker les résultats
    t = x0:h:xf;
    y = zeros(size(t));
    y(1) = y0;

    % Intégration numérique utilisant le schéma de Runge-Kutta d'ordre 1 (Euler)
    for n = 1:length(t)-1
        y(n+1) = RK_scheme(t(n), y(n), h);
    end

    % Solution analytique
    y_ana = y_sol_ana(t);

    % Affichage des résultats
    figure;
    plot(t, y, 'b-o', 'DisplayName', 'Solution numérique');
    hold on;
    plot(t, y_ana, 'r--', 'DisplayName', 'Solution analytique');
    xlabel('x');
    ylabel('y');
    title('Comparaison des solutions numérique et analytique');
    legend show;
    grid on;
end

function dydt = DE(t, y)
    % Équation différentielle : dy/dt = -2*t*y
    dydt = -2 * t * y;
end

function y_next = RK_scheme(t, y, h)
    % Schéma de Runge-Kutta d'ordre 1 (Euler)
    k1 = h * DE(t, y);
    y_next = y + k1;
end

function y_ana = y_sol_ana(t)
    % Solution analytique de l'équation différentielle
    % Pour dy/dt = -2*t*y, la solution est y = exp(-t^2)
    y_ana = exp(-t.^2);
end

% Définir les coordonnées des différentes parties de l'autruche
corps = [0 1 2 3 4 5 5.5 6 6 6 5 4 3 2 1 0 0];
cou = [5.5 5.7 6.5 6.8 6.8 6.5 6.2 6 5.7];
tete = [6.8 7.2 7.5 7.8 8 7.8 7.5 7.2 6.8 6.5 6.2 6.1 6.1];
bouche = [7.2 7.4 7.6];
oeil = [7.6 7.7 7.9 7.8];
plume = [1.5 1.7 2 2.2 2.5 2.7 3 3.2 3.5 3.7 4 4.2 4.5 4.7 5 5.2];
patte1 = [0.5 0.6 0.8];
patte2 = [0.5 0.4 0.2];
patte3 = [3.5 3.6 3.8];
patte4 = [3.5 3.4 3.2];

% Dessiner l'autruche
hold on;
plot(corps, 'k', 'LineWidth', 2);
plot(cou, 'k', 'LineWidth', 2);
plot(tete, 'k', 'LineWidth', 2);
plot(bouche, 'k', 'LineWidth', 2);
plot(oeil, 'ko', 'MarkerSize', 8, 'LineWidth', 1);
plot(plume, 'k', 'LineWidth', 2);
plot(patte1, 'k', 'LineWidth', 2);
plot(patte2, 'k', 'LineWidth', 2);
plot(patte3, 'k', 'LineWidth', 2);
plot(patte4, 'k', 'LineWidth', 2);

% Ajouter des détails
text(7.8, 7.9, 'o', 'FontSize', 14);
text(2.5, 1, 'Ceci est une autruche', 'FontSize', 12);

% Ajouter des axes
axis equal;
axis off;
hold off;

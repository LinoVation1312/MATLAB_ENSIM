% Nettoyer le plot précédent
clf;

% Définir les paramètres
rayon_boule = 2;
longueur_tube = 5;
rayon_tube = 0.5;

% Dessiner la première boule
theta = linspace(0, 2*pi, 100);
x_boule1 = rayon_boule * cos(theta) - rayon_boule - longueur_tube;
y_boule1 = rayon_boule * sin(theta);
fill(x_boule1, y_boule1, 'r'); % Remplissage rouge pour la première boule

% Dessiner la deuxième boule
x_boule2 = rayon_boule * cos(theta) + rayon_boule + longueur_tube;
y_boule2 = rayon_boule * sin(theta);
fill(x_boule2, y_boule2, 'b'); % Remplissage bleu pour la deuxième boule

% Dessiner le tube
x_tube = [rayon_boule - longueur_tube, rayon_boule + longueur_tube];
y_tube = [0, 0];
plot(x_tube, y_tube, 'k', 'LineWidth', 3); % Tube noir

% Ajouter des détails
text(-2, 0, 'Boule 1', 'FontSize', 12, 'Color', 'r');
text(6, 0, 'Boule 2', 'FontSize', 12, 'Color', 'b');

% Ajouter des axes
axis equal;
axis off;

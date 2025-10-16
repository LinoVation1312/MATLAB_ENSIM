clear
close all

gold=imread("gold-text.png");
g=imread("g-letter.jpg");

gold2 = double(gold);
g_letter = double(g);


correlation = normxcorr2(g_letter, gold2);

% Trouver la position du maximum de corrélation
[ypeak, xpeak] = find(correlation == max(correlation(:)));

% Ajuster les coordonnées pour tenir compte de la taille de l'image petite
yoffSet = ypeak - size(g_letter, 1);
xoffSet = xpeak - size(g_letter, 2);

% Afficher l'image grande
figure;
imshow(gold);
hold on;

% Dessiner un rectangle autour de la zone détectée
rectangle('Position', [xoffSet, yoffSet, size(g_letter, 2), size(g_letter, 1)], ...
          'EdgeColor', 'r', 'LineWidth', 2);

title('Position de la lettre détectée');
hold off;
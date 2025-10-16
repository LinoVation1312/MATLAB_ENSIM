close all;
clear all;
clc;

size = 8;

% 1 pour rouge et 0 pour bleu
pattern = [1, 0; 0, 1]; % Rouge et bleu

% Créer l'échiquier en répétant le pattern
chessboard = repmat(pattern, size/2, size/2);

% Définir la colormap : rouge et bleu
colormap_custom = [1 0 0; 0 0 1]; % [Rouge; Bleu]

% Affichage de l'échiquier INDEXED
figure;
imagesc(chessboard); % Affiche l'échiquier
colormap(colormap_custom); % Applique la colormap
axis equal; % grille carrée
axis off; % on enlève la grille
title('Échiquier Rouge et Bleu (Indexed)'); %titre

% Sauvegarder l'échiquier INDEXED en format TIFF
imwrite(chessboard, colormap_custom, 'chessboard_indexed.tif');

% Convertir l'échiquier indexed en RGB avec ind2rgb
% ATTENTION : Les valeurs de chessboard doivent commencer à 1 pour ind2rgb
chessboard = chessboard + 1; % Décalage des valeurs de 0 et 1 à 1 et 2
chessboard_rgb = ind2rgb(chessboard, [1 0 0;0 0 1]);

% Affichage de l'échiquier RGB
figure;
imagesc(chessboard_rgb); % Affiche l'échiquier RGB
axis equal; % grille carrée
axis off; % on enlève la grille
title('Échiquier Rouge et Bleu (RGB)'); %titre

% Sauvegarder l'échiquier RGB en format TIFF
imwrite(chessboard_rgb, 'chessboard_rgb.tif');
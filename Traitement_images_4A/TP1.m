close all

%% chemin du dossier contenant les images
imageFolder = 'H:\Home\Documents\MATLAB\Traitement_images_4A';


% % 1)
% 
% % image indexée
% [treesImage, treesColormap] = imread(fullfile(imageFolder, 'trees.tif'));
% figure, imshow(treesImage, treesColormap);
% title('trees.tif (Image indexée)');
% 
% 
% % image Truecolor
% lenaImage = imread(fullfile(imageFolder, 'lena.tif'));
% figure, imshow(lenaImage);
% title('lena.tif (Image Truecolor)');
% 
% % image en niveaux de gris
% goldTextImage = imread(fullfile(imageFolder, 'gold-text.png'));
% figure, imshow(goldTextImage);
% title('gold-text.png (Image en niveaux de gris)');

% 2)

% 1. Lecture de trees.tif (indexée)
[treesImage, treesColormap] = imread(fullfile(imageFolder, 'trees.tif'));

% niveaux de gris
treesGray = ind2gray(treesImage, treesColormap);

% Inversion des couleurs
treesInverted = imcomplement(treesGray);

figure, imshow(treesGray);
title('trees.tif - Niveaux de gris');
figure, imshow(treesInverted);
title('trees.tif - Inversée');


% 2. Lecture de lena.tif (Truecolor)
lenaImage = imread(fullfile(imageFolder, 'lena.tif'));

% Conversion en niveaux de gris
lenaGray = rgb2gray(lenaImage);

% Inversion des couleurs
lenaInverted = imcomplement(lenaGray);


figure, imshow(lenaGray);
title('lena.tif - Niveaux de gris');
figure, imshow(lenaInverted);
title('lena.tif - Inversée');


% 3. Lecture de gold-text.png (niveaux de gris)
goldTextImage = imread(fullfile(imageFolder, 'gold-text.png'));

% Inversion des couleurs
goldTextInverted = imcomplement(goldTextImage);

% Affichage
figure, imshow(goldTextImage);
title('gold-text.png - Niveaux de gris');
figure, imshow(goldTextInverted);
title('gold-text.png - Inversée');

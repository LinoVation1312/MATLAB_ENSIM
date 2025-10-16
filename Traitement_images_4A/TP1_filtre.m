close all

A=[357 2411 4464 2411 357].*0.0001; %filtre ligne

Filtre=A.'*A; %filtre 2D, il est d'ailleurs doublement symétrique, donc égal au masque


figure, freqz2(Filtre)
title("reponse en fréquence 2D du filtre")

% Charger l'image
gold = imread("gold-text.png");


gold_f = filter2(Filtre,gold);
gold_filtre=uint8(gold_f);



Filtre2=[-1 -4 -1 ; -4 26 -4; -1 -4 -1]*1/6;

figure, freqz2(Filtre2)
gold2=filter2(Filtre2,gold_filtre);
gold2f=uint8(gold2);

% Afficher l'image originale et l'image filtrée
figure;
subplot(1, 3, 1);
imshow(gold);
title('Image originale');

subplot(1, 3, 2);
imshow(gold_filtre);
title('Image filtrée');

subplot(1,3,3)
imshow(gold2f)
title("image passe haut + passe bas")

% Sauvegarder l'image filtrée (optionnel)
imwrite(image_filtree, 'H:\Home\Documents\MATLAB\Traitement_images_4A\gold-text_filtree.png');

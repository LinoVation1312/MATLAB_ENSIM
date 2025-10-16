function jeuStrategieDeuxJoueurs()
    % Jeu de stratégie à deux joueurs

    % Initialiser les actions possibles
    actionsPossibles = {'Pierre', 'Papier', 'Ciseaux'};

    % Initialiser les joueurs
    joueurs = {'Joueur 1', 'Joueur 2'};

    disp('Bienvenue dans le jeu de stratégie à deux joueurs !');
    disp('Chaque joueur doit choisir parmi les actions suivantes :');
    disp('1. Pierre');
    disp('2. Papier');
    disp('3. Ciseaux');

    % Demander aux joueurs de faire leurs choix
    choixJoueur1 = demanderChoix(joueurs{1}, actionsPossibles);
    choixJoueur2 = demanderChoix(joueurs{2}, actionsPossibles);

    % Afficher les choix des joueurs
    disp([joueurs{1}, ' a choisi ', actionsPossibles{choixJoueur1}]);
    disp([joueurs{2}, ' a choisi ', actionsPossibles{choixJoueur2}]);

    % Déterminer le gagnant
    resultat = determinerResultat(choixJoueur1, choixJoueur2);
    if resultat == 0
        disp('C''est un match nul !');
    elseif resultat == 1
        disp([joueurs{1}, ' remporte la manche !']);
    else
        disp([joueurs{2}, ' remporte la manche !']);
    end
end

function choix = demanderChoix(joueur, actionsPossibles)
    % Demander à un joueur de faire un choix parmi les actions possibles
    disp([joueur, ', faites votre choix :']);
    for i = 1:length(actionsPossibles)
        disp([num2str(i), '. ', actionsPossibles{i}]);
    end

    choix = input('Entrez le numéro de votre choix : ');

    % Vérifier que le choix est valide
    while ~ismember(choix, 1:length(actionsPossibles))
        disp('Choix invalide. Réessayez.');
        choix = input('Entrez le numéro de votre choix : ');
    end
end

function resultat = determinerResultat(choixJoueur1, choixJoueur2)
    % Déterminer le résultat du jeu en fonction des choix des joueurs
    % 0 : Match nul, 1 : Joueur 1 gagne, 2 : Joueur 2 gagne

    if choixJoueur1 == choixJoueur2
        resultat = 0; % Match nul
    elseif (choixJoueur1 == 1 && choixJoueur2 == 3) || ...
           (choixJoueur1 == 2 && choixJoueur2 == 1) || ...
           (choixJoueur1 == 3 && choixJoueur2 == 2)
        resultat = 1; % Joueur 1 gagne
    else
        resultat = 2; % Joueur 2 gagne
    end
end

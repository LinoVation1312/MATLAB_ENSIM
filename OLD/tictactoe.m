function tictactoe()
    % Initialisation du plateau de jeu
    board = zeros(3, 3);

    % Début du jeu
    disp('Bienvenue dans le jeu Tic Tac Toe !');
    disp('Pour jouer, entrez les coordonnées sous la forme "ligne, colonne".');
    disp('Exemple : 2,3 pour placer votre symbole dans la deuxième ligne, troisième colonne.');

    % Affichage du plateau initial
    displayBoard(board);

    % Boucle de jeu
    currentPlayer = 1;
    while true
        % Demander au joueur actuel de faire un mouvement
        fprintf('Joueur %d, c''est votre tour.\n', currentPlayer);
        move = input('Entrez les coordonnées (sous la forme "ligne, colonne"): ');

        % Vérifier si le mouvement est valide
        if isValidMove(board, move)
            % Effectuer le mouvement
            board(move(1), move(2)) = currentPlayer;

            % Afficher le plateau mis à jour
            displayBoard(board);

            % Vérifier s'il y a un gagnant
            if checkWinner(board, currentPlayer)
                fprintf('Le joueur %d remporte la partie ! Félicitations!\n', currentPlayer);
                break;
            end

            % Vérifier s'il y a égalité
            if isBoardFull(board)
                disp('La partie est un match nul. Bien joué !');
                break;
            end

            % Changer de joueur
            currentPlayer = 3 - currentPlayer;
        else
            disp('Mouvement invalide. Réessayez.');
        end
    end
end

function displayBoard(board)
    % Affiche le plateau de jeu
    for i = 1:3
        for j = 1:3
            if board(i, j) == 0
                fprintf(' - ');
            elseif board(i, j) == 1
                fprintf(' X ');
            elseif board(i, j) == 2
                fprintf(' O ');
            end

            if j < 3
                fprintf('|');
            end
        end

        fprintf('\n');

        if i < 3
            fprintf('-----------\n');
        end
    end

    fprintf('\n');
end

function valid = isValidMove(board, move)
    % Vérifie si le mouvement est valide
    valid = false;

    if all(move >= 1) && all(move <= 3) && board(move(1), move(2)) == 0
        valid = true;
    end
end

function winner = checkWinner(board, player)
    % Vérifie s'il y a un gagnant
    winner = false;

    % Vérifier les lignes et les colonnes
    for i = 1:3
        if all(board(i, :) == player) || all(board(:, i) == player)
            winner = true;
            return;
        end
    end

    % Vérifier les diagonales
    if all(diag(board) == player) || all(diag(flipud(board)) == player)
        winner = true;
    end
end

function full = isBoardFull(board)
    % Vérifie si le plateau est plein
    full = all(board(:) ~= 0);
end
func demanderTailleGrille() -> Int {
    var tailleGrille: Int? = nil
    
    // Boucle jusqu'à ce que l'utilisateur entre un nombre valide
    while tailleGrille == nil {
        print("Entrez la taille de la grille (3 ou 4): ", terminator: "")
        
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine(), let nombre: Int = Int(input), nombre >= 3 && nombre <= 4 {
            tailleGrille = nombre
        } else {
            print("Entrée invalide")
        }
    }
    
    return tailleGrille!
}

func demanderNombreJoueur() -> Int {
    var nombreDeJoueur: Int? = nil
    
    // Boucle jusqu'à ce que l'utilisateur entre un nombre valide
    while nombreDeJoueur == nil {
        print("Entrez le nombre de joueur (2 ou 6): ", terminator: "")
        
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine(), let nombre: Int = Int(input), nombre >= 2 && nombre <= 6 {
            nombreDeJoueur = nombre
        } else {
            print("Entrée invalide")
        }
    }
    
    return nombreDeJoueur!
}

func demanderNomJoueurs(nombreDeJoueur: Int) -> [String] {
        var nomsJoueurs: [String] = []

        for i: Int in 1...nombreDeJoueur {
            let nom: String = demanderNomJoueur(numeroJoueur: i)
            nomsJoueurs.append(nom)
        }

        return nomsJoueurs
}

func demanderNomJoueur(numeroJoueur: Int) -> String {
        print("Entrez le nom du joueur \(numeroJoueur): ", terminator: "")
        return readLine() ?? "Joueur \(numeroJoueur)"
}

func afficherGrilles(joueurs: [Joueur], grilles: [GrilleImpl]) {
    // Boucle sur chaque joueur pour afficher sa grille
    for i in 0..<joueurs.count {
        let joueur = joueurs[i]
        let grille = grilles[i]
        
        // Appel de la fonction afficherGrille pour chaque joueur
        afficherGrille(nomJoueur: joueur.nom, grille: grille)
    }
}

func afficherGrille(nomJoueur: String, grille: GrilleImpl) {
        print("Grille de \(nomJoueur):")
        for ligne in grille.cartes {
            for carte in ligne {
                if let carte = carte {
                    print(carte.estRetournée ? "\(carte.numero) " : "X ", terminator: "")
                } else {
                    print("[X] ", terminator: "")
                }
            }
            print("") // Nouvelle ligne après chaque ligne de la grille
        }
        print("") // Ajout d'une ligne vide pour séparer les grilles des joueurs
}
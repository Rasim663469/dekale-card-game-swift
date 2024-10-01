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
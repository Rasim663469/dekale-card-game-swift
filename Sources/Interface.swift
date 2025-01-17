func demanderTailleGrille() -> Int {
    var tailleGrille: Int? = nil
    
    // Boucle jusqu'à ce que l'utilisateur entre un nombre valide
    while tailleGrille == nil {
        print()
        print("Entrez la taille de la grille (3 ou 4): ", terminator: "")
        
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine(), let nombre: Int = Int(input), nombre >= 3 && nombre <= 4 {
            tailleGrille = nombre
        } else {
            printColor("Entrée invalide", color: "red")
        }
    }
    
    return tailleGrille!
}

func demanderNombreJoueur() -> Int {
    var nombreDeJoueur: Int? = nil
    
    // Boucle jusqu'à ce que l'utilisateur entre un nombre valide
    while nombreDeJoueur == nil {
        print()
        print("Entrez le nombre de joueur (2 ou 4): ", terminator: "")
        
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine(), let nombre: Int = Int(input), nombre >= 2 && nombre <= 4 {
            nombreDeJoueur = nombre
        } else {
            printColor("Entrée invalide", color: "red")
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

private func demanderNomJoueur(numeroJoueur: Int) -> String {
    var nom: String? = nil
    
    // Boucle jusqu'à ce que l'utilisateur entre un nom valide
    while nom == nil || nom!.isEmpty {
        print()
        print("Entrez le nom du joueur numéro \(numeroJoueur): ", terminator: "")
                
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine(), !input.isEmpty {
            nom = input
        } else {
            printColor("Entrée invalide", color: "red")
        }
    }
    
    return nom!
}

func afficherGrilleJoueur(joueur: Joueur){
    print()
    print("Grille de " + joueur.nom)
    
    for ligne: [Carte?] in joueur.grille{
        for carte: Carte? in ligne{
            if let carte: Carte = carte {
                if carte.numero == 10 {
                    print(carte.estRetournée ? "X " : "* ", terminator: "")
                } else {
                    print(carte.estRetournée ? "\(carte.numero) " : "* ", terminator: "")
                }
            } else {
                print("  ", terminator: "")
            }
        }
        print("")
    }
}

func demanderCarteGrille(joueur: Joueur, tailleDeGrille: Int) -> (Int, Int) {
    var position: (Int, Int)? = nil

    // Boucle jusqu'à ce que l'utilisateur entre des coordonnées valides
    while position == nil {
        print()
        print("\(joueur.nom), entrez les coordonnées (entre 1 et \(tailleDeGrille)) comme tel: numéro_ligne numéro_colonne : ", terminator: "")

        // Lire l'entrée de l'utilisateur
        if let input: String = readLine() {
            let valeurs: [Int] = input.split(separator: " ").compactMap { Int($0) }

            if valeurs.count == 2, (1...tailleDeGrille).contains(valeurs[0]), (1...tailleDeGrille).contains(valeurs[1]) {
                position = (valeurs[0], valeurs[1])
            } else {
                printColor("Coordonnées invalides. Veuillez réessayer.", color: "red")
            }
        }
    }

    return position!
}

func afficherCentre(centre: [Carte?]) {
    print()
    print("voici les cartes disponibles: ")
    for carte: Carte? in centre {
        if let carte: Carte = carte {
            print(carte.numero, terminator: " ")
        } else {
            print("_", terminator: " ")
        }
    }
    print("")
}

func printCarte(joueur: Joueur, carte: Carte) {
    print("\(joueur.nom), voici votre carte: \(carte.numero)")
}

func afficherPremierJoueur(joueur: Joueur) {
    print()
    print("\(joueur.nom) commence !")
}

func demanderCarteCentre(joueur: Joueur, centre: [Int?]) -> Int {
    var numCarte: Int? = nil
    
    // Boucle jusqu'à ce que l'utilisateur entre un nombre valide
    while numCarte == nil {
        print()
        print("\(joueur.nom), choisissez une carte parmis celles disponibles: ", terminator: "")
        
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine(), let nombre: Int = Int(input), centre.contains(nombre) {
            numCarte = nombre
        } else {
            printColor("Entrée invalide", color: "red")
        }
    }
    
    return numCarte!
}

func afficheGrilleAvecFleches(grille: [[Carte?]], ligne: Int, col: Int, haut: Bool, bas: Bool, gauche: Bool, droite: Bool){
    
    let tailleGrille: Int = grille.count

    //Premiere ligne    
    var printLigne: String = String(repeating: " ", count: 2*col + 1) // Espaces avant la flèche
    
    if bas { printLigne += "↓" }
    else { printLigne += " " }
    print(printLigne)
    
    //Milieu
    var l: Int=0, c: Int=0
    for ligneGrille: [Carte?] in grille {
        for carte: Carte? in ligneGrille {
            if let carte: Carte = carte {
                let carteAffichage = carte.numero == 10 ? "X" : "\(carte.numero)"
                if l == ligne && c == 0 && droite {
                    print(carte.estRetournée ? "→\(carteAffichage)" : "→*", terminator: "")
                } else if l == ligne && c == tailleGrille - 1 && gauche {
                    print(carte.estRetournée ? " \(carteAffichage)←" : " *←", terminator: "")
                } else {
                    print(carte.estRetournée ? " \(carteAffichage)" : " *", terminator: "")
                }
            } else {
                print("  ", terminator: "")
            }
            c += 1
        }
        c = 0
        l += 1
        print("")
    }

    //Derniere ligne
    printLigne = String(repeating: " ", count: 2*col + 1) // Espaces avant la flèche
    
    if haut { printLigne += "↑" }
    else { printLigne += " " }
    print(printLigne)
}

func demanderDirection(nom: String, haut: Bool, bas: Bool, gauche: Bool, droite: Bool) -> String {
    var direction: String? = nil
    
    // Boucle jusqu'à ce que l'utilisateur entre une direction valide
    while direction == nil {
        print()
        print("\(nom), entrez la direction (haut, bas, gauche, droite) suivant le sens de la flèche: ", terminator: "")
        
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine() {
            switch input {
            case "haut" where haut, "bas" where bas, "gauche" where gauche, "droite" where droite:
                direction = input
            case "haut": printColor("Vous ne pouvez pas l'insérer par le haut", color: "red")
            case "gauche": printColor("Vous ne pouvez pas l'insérer par la gauche", color: "red")
            case "droite": printColor("Vous ne pouvez pas l'insérer par la droite", color: "red")
            case "bas": printColor("Vous ne pouvez pas l'insérer par le bas", color: "red")
            default: printColor("Entrée invalide", color: "red")
            }
        }
    }

    return direction!
}

func printScore(joueur: Joueur) {
    print()
    print("Score de \(joueur.nom): \(joueur.score)")
}
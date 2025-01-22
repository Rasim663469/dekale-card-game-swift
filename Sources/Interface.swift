func demanderTailleGrille() -> Int {
    var tailleGrille: Int? = nil
    
    while tailleGrille == nil {
        print()
        print("Entrez la taille de la grille (3 ou 4): ", terminator: "")
        
        if let input: String = readLine(), let nombre: Int = Int(input), nombre >= 3 && nombre <= 4 {
            tailleGrille = nombre
        } else {
            printColor("Entrée invalide", color: "rouge")
        }
    }
    
    guard let tailleGrille: Int = tailleGrille else {
        fatalError("Taille de grille vide")
    }
    return tailleGrille
}

func demanderNombreJoueur() -> Int {
    var nombreDeJoueur: Int? = nil
    
    while nombreDeJoueur == nil {
        print()
        print("Entrez le nombre de joueur (2 ou 4): ", terminator: "")
        
        if let input: String = readLine(), let nombre: Int = Int(input), nombre >= 2 && nombre <= 4 {
            nombreDeJoueur = nombre
        } else {
            printColor("Entrée invalide", color: "rouge")
        }
    }
    
    guard let nombreDeJoueur: Int = nombreDeJoueur else {
        fatalError("Nombre de joueur vide")
    }
    return nombreDeJoueur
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
    
    while nom == nil || nom!.isEmpty {
        print()
        print("Entrez le nom du joueur numéro \(numeroJoueur): ", terminator: "")
                
        if let input: String = readLine(), !input.isEmpty {
            nom = input
        } else {
            printColor("Entrée invalide", color: "rouge")
        }
    }
    
    guard let nom: String = nom else {
        fatalError("Nom invalide")
    }
    return nom
}

func afficherGrilleJoueur(joueur: Joueur, tailleGrille: Int) {
    print()
    print("Grille de " + joueur.nom)
    
    for ligne: Int in 0..<tailleGrille {
        for col: Int in 0..<tailleGrille {
            if let carte: Carte = joueur.getCarte(ligne: ligne, col: col) {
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

    while position == nil {
        print()
        print("\(joueur.nom), entrez les coordonnées (entre 1 et \(tailleDeGrille)) comme tel: numéro_ligne numéro_colonne : ", terminator: "")

        if let input: String = readLine() {
            let valeurs: [Int] = input.split(separator: " ").compactMap { Int($0) }

            if valeurs.count == 2, (1...tailleDeGrille).contains(valeurs[0]), (1...tailleDeGrille).contains(valeurs[1]) {
                position = (valeurs[0], valeurs[1])
            } else {
                printColor("Coordonnées invalides. Veuillez réessayer.", color: "rouge")
            }
        }
    }

    guard let position: (Int, Int) = position else {
        fatalError("Position vide")
    }
    return position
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
    
    while numCarte == nil {
        print()
        print("\(joueur.nom), choisissez une carte parmis celles disponibles: ", terminator: "")
        
        if let input: String = readLine(), let nombre: Int = Int(input), centre.contains(nombre) {
            numCarte = nombre
        } else {
            printColor("Entrée invalide", color: "rouge")
        }
    }
    
    guard let numCarte: Int = numCarte else {
        fatalError("Carte vide")
    }
    return numCarte
}

func afficheGrilleAvecFleches(joueur: Joueur, tailleGrille: Int, ligne: Int, col: Int, haut: Bool, bas: Bool, gauche: Bool, droite: Bool){
    
    var printLigne: String = String(repeating: " ", count: 2*col + 1)
    
    if bas { printLigne += "↓" }
    else { printLigne += " " }
    print(printLigne)
    
    for l:Int in 0..<tailleGrille {
        for c:Int in 0..<tailleGrille {
            if let carte: Carte = joueur.getCarte(ligne: l, col: c) {
                let carteAffichage: String = carte.numero == 10 ? "X" : "\(carte.numero)"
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
        }
        print("")
    }

    printLigne = String(repeating: " ", count: 2*col + 1)
    
    if haut { printLigne += "↑" }
    else { printLigne += " " }
    print(printLigne)
}

func demanderDirection(nom: String, haut: Bool, bas: Bool, gauche: Bool, droite: Bool) -> String {
    var direction: String? = nil
    
    while direction == nil {
        print()
        print("\(nom), entrez la direction (haut, bas, gauche, droite) suivant le sens de la flèche: ", terminator: "")
        
        if let input: String = readLine() {
            switch input {
            case "haut" where haut, "bas" where bas, "gauche" where gauche, "droite" where droite:
                direction = input
            case "haut": printColor("Vous ne pouvez pas l'insérer par le haut", color: "rouge")
            case "gauche": printColor("Vous ne pouvez pas l'insérer par la gauche", color: "rouge")
            case "droite": printColor("Vous ne pouvez pas l'insérer par la droite", color: "rouge")
            case "bas": printColor("Vous ne pouvez pas l'insérer par le bas", color: "rouge")
            default: printColor("Entrée invalide", color: "rouge")
            }
        }
    }

    guard let direction: String = direction else {
        fatalError("Direction vide")
    }
    return direction
}

func printScore(joueur: Joueur) {
    print()
    print("Score de \(joueur.nom): \(joueur.score)")
}

func printOrdre(joueurs: [Joueur]) {
    print()
    print("Ordre des joueurs: ", terminator: "")
    for joueur: Joueur in joueurs {
        print(joueur.nom, terminator: ", ")
    }
    print()
}
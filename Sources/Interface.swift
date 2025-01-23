// Fonction pour demander la taille de la grille au joueur
// - Retour : La taille de la grille choisie (Int).
// - Préconditions : L'utilisateur doit entrer un nombre entier valide (3 ou 4).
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

// Fonction pour demander le nombre de joueurs
// - Retour : Le nombre de joueurs (Int).
// - Préconditions : L'utilisateur doit entrer un nombre entier valide (2 ou 4).
func demanderNombreJoueur() -> (Int,Int) {
    var nombreDeJoueur: Int? = nil
    var nombreDeIA: Int? = nil
    
    while nombreDeJoueur == nil {
        print()
        print("Entrez le nombre de joueur et le nombre d'IA (total entre 2 et 4): ", terminator: "")
        
        if let input: String = readLine() {
            let valeurs: [Int] = input.split(separator: " ").compactMap { Int($0) }

            if valeurs.count == 2, valeurs[0] + valeurs[1] <= 4, valeurs[0] + valeurs[1] >= 2 {
                (nombreDeJoueur, nombreDeIA) = (valeurs[0], valeurs[1])
            } else {
                printColor("Coordonnées invalides. Veuillez réessayer.", color: "rouge")
            }
        }
    }
    
    guard   let nombreDeJoueur: Int = nombreDeJoueur,
            let nombreDeIA: Int = nombreDeIA else {
        fatalError("Nombre de joueur vide")
    }
    return (nombreDeJoueur,nombreDeIA)
}

// Fonction pour demander les noms des joueurs
// - Paramètre : nombreDeJoueur (Int) - Nombre de joueurs.
// - Retour : Tableau contenant les noms des joueurs ([String]).
func demanderNomJoueurs(nombreDeJoueur: Int) -> [String] {
    var nomsJoueurs: [String] = []

    for i in 1...nombreDeJoueur {
        let nom = demanderNomJoueur(numeroJoueur: i)
        nomsJoueurs.append(nom)
    }

    return nomsJoueurs
}

// Fonction privée pour demander le nom d'un joueur spécifique
// - Paramètre : numeroJoueur (Int) - Numéro du joueur.
// - Retour : Le nom du joueur (String).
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

func afficherGrilleJoueur(joueur: ProtocolJoueur, tailleGrille: Int) {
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

// Fonction pour demander une position dans la grille
// - Paramètres :
//   - joueur (Joueur) - Le joueur en cours.
//   - tailleDeGrille (Int) - Taille de la grille.
// - Retour : Coordonnées choisies sous forme de tuple (Int, Int).
func demanderCarteGrille(joueur: ProtocolJoueur, tailleDeGrille: Int) -> (Int, Int) {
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

// Fonction pour afficher les cartes disponibles au centre
// - Paramètre : centre ([Carte?]) - Les cartes disponibles au centre.
func afficherCentre(centre: [Carte?]) {
    print()
    print("Voici les cartes disponibles :")
    for carte in centre {
        if let carte = carte {
            print(carte.numero, terminator: " ")
        } else {
            print("_", terminator: " ")
        }
    }
    print("")
}

// Fonction pour afficher une carte attribuée à un joueur
// - Paramètres :
//   - joueur (Joueur) - Le joueur recevant la carte.
//   - carte (Carte) - La carte à afficher.
func printCarte(joueur: ProtocolJoueur, carte: Carte) {
    print("\(joueur.nom), voici votre carte : \(carte.numero)")
}

// Fonction pour afficher le joueur qui commence
// - Paramètre : joueur (Joueur) - Le joueur sélectionné pour commencer.
func afficherPremierJoueur(joueur: ProtocolJoueur) {
    print()
    print("\(joueur.nom) commence !")
}

// Fonction pour demander une carte parmi celles disponibles au centre
// - Paramètres :
//   - joueur (Joueur) - Le joueur effectuant le choix.
//   - centre ([Int?]) - Les cartes disponibles (entiers).
// - Retour : Numéro de la carte choisie (Int).
func demanderCarteCentre(joueur: ProtocolJoueur, centre: [Int?]) -> Int {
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

func afficheGrilleAvecFleches(joueur: ProtocolJoueur, tailleGrille: Int, ligne: Int, col: Int, haut: Bool, bas: Bool, gauche: Bool, droite: Bool){
    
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

// Fonction pour demander une direction à l'utilisateur
// - Paramètres :
//   - nom (String) - Nom du joueur.
//   - haut, bas, gauche, droite (Bool) - Directions possibles.
// - Retour : La direction choisie (String).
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

// Fonction pour afficher le score d'un joueur
// - Paramètre : joueur (Joueur) - Le joueur dont le score doit être affiché.
func printScore(joueur: ProtocolJoueur) {
    print()
    print("Score de \(joueur.nom): \(joueur.score)")
}

func printOrdre(joueurs: [ProtocolJoueur]) {
    print()
    print("Ordre des joueurs: ", terminator: "")
    for joueur: ProtocolJoueur in joueurs {
        print(joueur.nom, terminator: ", ")
    }
    print()
}
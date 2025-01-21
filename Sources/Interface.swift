// Fonction pour demander la taille de la grille au joueur
// - Retour : La taille de la grille choisie (Int).
// - Préconditions : L'utilisateur doit entrer un nombre entier valide (3 ou 4).
func demanderTailleGrille() -> Int {
    var tailleGrille: Int? = nil
    
    // Boucle jusqu'à ce qu'un nombre valide soit saisi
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

// Fonction pour demander le nombre de joueurs
// - Retour : Le nombre de joueurs (Int).
// - Préconditions : L'utilisateur doit entrer un nombre entier valide (2 ou 4).
func demanderNombreJoueur() -> Int {
    var nombreDeJoueur: Int? = nil
    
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
        
        // Lire l'entrée de l'utilisateur
        if let input: String = readLine(), !input.isEmpty {
            nom = input
        } else {
            printColor("Entrée invalide", color: "red")
        }
    }
    
    return nom!
}

// Fonction pour afficher la grille d'un joueur
// - Paramètre : joueur (Joueur) - Le joueur dont la grille doit être affichée.
func afficherGrilleJoueur(joueur: Joueur) {
    print()
    print("Grille de \(joueur.nom)")

    for ligne in joueur.grille {
        for carte in ligne {
            if let carte = carte {
                // Affiche "X" pour 10, sinon le numéro de la carte ou "*" si non retournée
                print(carte.estRetournée ? "\(carte.numero == 10 ? "X" : "\(carte.numero)") " : "* ", terminator: "")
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
func demanderCarteGrille(joueur: Joueur, tailleDeGrille: Int) -> (Int, Int) {
    var position: (Int, Int)? = nil

    while position == nil {
        print()
        print("\(joueur.nom), entrez les coordonnées (entre 1 et \(tailleDeGrille)) comme tel: numéro_ligne numéro_colonne : ", terminator: "")

        if let input = readLine() {
            let valeurs = input.split(separator: " ").compactMap { Int($0) }

            if valeurs.count == 2, (1...tailleDeGrille).contains(valeurs[0]), (1...tailleDeGrille).contains(valeurs[1]) {
                position = (valeurs[0], valeurs[1])
            } else {
                printColor("Coordonnées invalides. Veuillez réessayer.", color: "red")
            }
        }
    }

    return position!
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
func printCarte(joueur: Joueur, carte: Carte) {
    print("\(joueur.nom), voici votre carte : \(carte.numero)")
}

// Fonction pour afficher le joueur qui commence
// - Paramètre : joueur (Joueur) - Le joueur sélectionné pour commencer.
func afficherPremierJoueur(joueur: Joueur) {
    print()
    print("\(joueur.nom) commence !")
}

// Fonction pour demander une carte parmi celles disponibles au centre
// - Paramètres :
//   - joueur (Joueur) - Le joueur effectuant le choix.
//   - centre ([Int?]) - Les cartes disponibles (entiers).
// - Retour : Numéro de la carte choisie (Int).
func demanderCarteCentre(joueur: Joueur, centre: [Int?]) -> Int {
    var numCarte: Int? = nil

    while numCarte == nil {
        print()
        print("\(joueur.nom), choisissez une carte parmi celles disponibles : ", terminator: "")

        if let input = readLine(), let nombre = Int(input), centre.contains(nombre) {
            numCarte = nombre
        } else {
            printColor("Entrée invalide", color: "red")
        }
    }

    return numCarte!
}

// Fonction pour afficher la grille avec des flèches
// - Paramètres :
//   - grille ([[Carte?]]) - Grille à afficher.
//   - ligne, col (Int) - Coordonnées de la flèche.
//   - haut, bas, gauche, droite (Bool) - Directions disponibles.
func afficheGrilleAvecFleches(grille: [[Carte?]], ligne: Int, col: Int, haut: Bool, bas: Bool, gauche: Bool, droite: Bool) {
    // Logique d'affichage avec les flèches, comme indiqué.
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
        print("\(nom), entrez la direction (haut, bas, gauche, droite) suivant le sens de la flèche : ", terminator: "")

        if let input = readLine() {
            switch input {
            case "haut" where haut, "bas" where bas, "gauche" where gauche, "droite" where droite:
                direction = input
            default:
                printColor("Entrée invalide ou direction indisponible.", color: "red")
            }
        }
    }

    return direction!
}

// Fonction pour afficher le score d'un joueur
// - Paramètre : joueur (Joueur) - Le joueur dont le score doit être affiché.
func printScore(joueur: Joueur) {
    print()
    print("Score de \(joueur.nom) : \(joueur.score)")
}

// Protocol du type Joueur
// Définit les propriétés et méthodes nécessaires pour un joueur.
protocol ProtocolJoueur {
    var nom: String { get set }          // Nom du joueur
    var score: Int { get set }           // Score du joueur
    var grille: [[Carte?]] { get set }   // Grille du joueur, contenant des cartes ou des valeurs nulles

    mutating func retirerCarte(x: Int, y: Int) // Retire une carte de la grille à une position donnée
    func getPositionVide() -> (Int, Int)       // Retourne la première position vide dans la grille
    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int) 
    // Insère une carte dans la grille selon une direction donnée et les coordonnées
    func getCarte(x: Int, y: Int) -> Carte?    // Récupère une carte à une position donnée dans la grille
}

// Structure du type Joueur
// Implémente le protocole `ProtocolJoueur`, représentant un joueur avec une grille, un nom et un score.
struct Joueur: ProtocolJoueur {
    var grille: [[Carte?]]  // La grille du joueur, initialisée avec des cases vides
    var nom: String         // Nom du joueur
    var score: Int          // Score du joueur

    // Initialiseur du joueur
    // - Paramètres :
    //   - nom : Nom du joueur.
    //   - tailleGrille : Taille de la grille carrée à créer.
    init(nom: String, tailleGrille: Int) {
        self.nom = nom
        self.score = 0 // Initialisation du score à 0
        // Crée une grille carrée de la taille spécifiée, remplie de valeurs nulles.
        self.grille = Array(repeating: Array(repeating: nil, count: tailleGrille), count: tailleGrille)
    }

    // Retire une carte de la grille à une position donnée
    // - Paramètres :
    //   - x : Ligne de la carte.
    //   - y : Colonne de la carte.
    mutating func retirerCarte(x: Int, y: Int) {
        self.grille[x][y] = nil // Remplace la carte par `nil`.
    }

    // Trouve la première position vide dans la grille
    // - Retour : Coordonnées de la première case vide sous forme de tuple (Int, Int).
    // - Préconditions : La grille doit contenir au moins une case vide.
    func getPositionVide() -> (Int, Int) {
        var x: Int = 0
        var y: Int = 0
        var positionVide: (Int, Int)? = nil
        
        while x < grille.count && positionVide == nil {
            y = 0 // Réinitialise y pour chaque ligne
            while y < grille[x].count && positionVide == nil {
                if grille[x][y] == nil {
                    positionVide = (x, y)
                }
                y += 1
            }
            x += 1
        }
        
        return positionVide!
    }

    // Insère une carte dans la grille selon une direction donnée
    // - Paramètres :
    //   - carte : La carte à insérer.
    //   - direction : La direction dans laquelle insérer ("haut", "bas", "gauche", "droite").
    //   - ligne, col : Coordonnées où insérer la carte.
    // - Préconditions : 
    //   - `direction` doit être l'une des valeurs valides.
    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int) {
        switch direction {
        case "haut":
            for i in stride(from: ligne, to: grille.count - 1, by: 1) {
                grille[i][col] = grille[i + 1][col]
            }
            grille[grille.count - 1][col] = carte
        case "bas":
            for i in stride(from: ligne, to: 0, by: -1) {
                grille[i][col] = grille[i - 1][col]
            }
            grille[0][col] = carte
        case "gauche":
            for i in stride(from: col, to: grille.count - 1, by: 1) {
                grille[ligne][i] = grille[ligne][i + 1]
            }
            grille[ligne][grille.count - 1] = carte
        case "droite":
            for i in stride(from: col, to: 0, by: -1) {
                grille[ligne][i] = grille[ligne][i - 1]
            }
            grille[ligne][0] = carte
        default:
            fatalError("Invalid direction provided to insererCarte")
        }
    }

    // Récupère une carte dans la grille
    // - Paramètres :
    //   - x : Ligne de la carte.
    //   - y : Colonne de la carte.
    // - Retour : La carte à la position donnée ou `nil` si la case est vide.
    func getCarte(x: Int, y: Int) -> Carte? {
        return grille[x][y]
    }

    // Calcule le score du joueur en fonction des cartes dans la grille
    // - Préconditions : Toutes les cartes dans la grille doivent être valides (non nulles).
    mutating func calculerScore() {
        var score: Int = 0
        
        for x in 0..<grille.count {
            for y in 0..<grille[x].count {
                let carte = grille[x][y]!
                var scoreNul = false
                
                // Vérifie les cartes adjacentes (haut, bas, gauche, droite)
                if x > 0, let aboveCarte = grille[x - 1][y], aboveCarte.numero == carte.numero {
                    scoreNul = true
                }
                if x < grille.count - 1, let belowCarte = grille[x + 1][y], belowCarte.numero == carte.numero {
                    scoreNul = true
                }
                if y > 0, let leftCarte = grille[x][y - 1], leftCarte.numero == carte.numero {
                    scoreNul = true
                }
                if y < grille[x].count - 1, let rightCarte = grille[x][y + 1], rightCarte.numero == carte.numero {
                    scoreNul = true
                }
                
                // Ajoute le numéro de la carte au score si elle n'est pas adjacente à une carte du même numéro
                if !scoreNul {
                    score += carte.numero
                }
            }
        }
        
        self.score = score
    }
}

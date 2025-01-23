// Protocol du type Joueur
// Définit les propriétés et méthodes nécessaires pour un joueur.
protocol ProtocolJoueur {
    // Le nom du joueur
    var nom: String { get set }
    
    // Le score du joueur, qui peut être modifié
    var score: Int { get set }

    // Méthode pour retirer une carte de la main ou du plateau du joueur aux coordonnées spécifiées
    // - Paramètres:
    //   - ligne: La ligne de la carte à retirer
    //   - col: La colonne de la carte à retirer
    mutating func retirerCarte(ligne: Int, col: Int)
    
    // Méthode pour obtenir la position d'un emplacement vide sur le plateau du joueur
    // - Retourne: Un tuple contenant les coordonnées (x, y) de la position vide
    func getPositionVide() -> (Int, Int)
    
    // Méthode pour insérer une carte dans la main ou sur le plateau du joueur dans une direction et une position spécifiées
    // - Paramètres:
    //   - carte: La carte à insérer
    //   - direction: La direction dans laquelle insérer la carte (par exemple, "gauche", "droite", "haut", "bas")
    //   - ligne: La ligne où la carte doit être insérée
    //   - col: La colonne où la carte doit être insérée
    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int)
    
    // Méthode pour obtenir une carte du plateau du joueur aux coordonnées spécifiées
    // - Paramètres:
    //   - ligne: La ligne de la carte à récupérer
    //   - col: La colonne de la carte à récupérer
    // - Retourne: La carte aux coordonnées spécifiées, ou nil s'il n'y a pas de carte
    func getCarte(ligne: Int, col: Int) -> Carte?
    
    // Méthode pour calculer le score du joueur en fonction de l'état actuel de son plateau ou de sa main
    mutating func calculerScore()
    
    // Méthode pour placer une carte à une position spécifique sur le plateau du joueur
    // - Paramètres:
    //   - ligne: La ligne où la carte doit être placée
    //   - col: La colonne où la carte doit être placée
    //   - carte: La carte à placer à la position spécifiée
    mutating func setCarte(ligne: Int, col: Int, carte: Carte)
}

// Structure du type Joueur
// Implémente le protocole `ProtocolJoueur`, représentant un joueur avec une grille, un nom et un score.
struct Joueur: ProtocolJoueur {
    private var grille: [[Carte?]]
    var nom: String
    var score: Int

    // Initialiseur du joueur
    // - Paramètres :
    //   - nom : Nom du joueur.
    //   - tailleGrille : Taille de la grille carrée à créer.
    init(nom: String, tailleGrille: Int) {
        self.nom = nom
        self.score = 0
        self.grille = Array(repeating: Array(repeating: nil, count: tailleGrille), count: tailleGrille)
    }

    mutating func retirerCarte(ligne: Int, col: Int) {
        guard ligne >= 0 && ligne < grille.count && col >= 0 && col < grille[ligne].count else {
            fatalError("Indices hors limites")
        }
        self.grille[ligne][col] = nil
    }

    // Trouve la première position vide dans la grille
    // - Retour : Coordonnées de la première case vide sous forme de tuple (Int, Int).
    // - Préconditions : La grille doit contenir au moins une case vide.
    func getPositionVide() -> (Int, Int) {
        var ligne: Int = 0
        var col: Int = 0
        var positionVide: (Int, Int)? = nil
        
        while ligne < grille.count && positionVide == nil {
            col = 0
            while col < grille.count && positionVide == nil {
                if grille[ligne][col] == nil {
                    positionVide = (ligne, col)
                }
                col += 1
            }
            ligne += 1
        }
        
        if let positionVide: (Int, Int) = positionVide {
            return positionVide
        } else {
            fatalError("Pas de position vide")
        }
    }

    // Insère une carte dans la grille selon une direction donnée
    // - Paramètres :
    //   - carte : La carte à insérer.
    //   - direction : La direction dans laquelle insérer ("haut", "bas", "gauche", "droite").
    //   - ligne, col : Coordonnées où insérer la carte.
    // - Préconditions : 
    //   - `direction` doit être l'une des valeurs valides.
    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int) {

        guard ligne >= 0 && ligne < grille.count && col >= 0 && col < grille[ligne].count else {
            fatalError("Indices hors limites")
        }
        
        switch direction {
            case "haut":
                for i: Int in stride(from: ligne, to: grille.count-1, by: 1) {
                    grille[i][col] = grille[i+1][col]
                }
                grille[grille.count-1][col] = carte
            case "bas":
                for i: Int in stride(from: ligne, to: 0, by: -1) {
                    grille[i][col] = grille[i-1][col]
                }
                grille[0][col] = carte
            case "gauche":
                for i: Int in stride(from: col, to: grille.count-1, by: 1) {
                    grille[ligne][i] = grille[ligne][i+1]
                }
                grille[ligne][grille.count-1] = carte
            case "droite":
                for i: Int in stride(from: col, to: 0, by: -1) {
                    grille[ligne][i] = grille[ligne][i-1]
                }
                grille[ligne][0] = carte
            default:
                fatalError("direction invalide")
        }
    }

    func getCarte(ligne: Int, col: Int) -> Carte? {
        return grille[ligne][col]
    }

    // Calcule le score du joueur en fonction des cartes dans la grille
    // - Préconditions : Toutes les cartes dans la grille doivent être valides (non nulles).
    mutating func calculerScore() {
        var score: Int = 0
        
        for x: Int in 0..<grille.count {
            for y: Int in 0..<grille[x].count {
                guard let carte: Carte = grille[x][y] else {
                    fatalError("Carte invalide")
                }
                var scoreNul: Bool = false
                
                if x > 0, let aboveCarte: Carte = grille[x-1][y], aboveCarte.numero == carte.numero {
                    scoreNul = true
                }
                if x < grille.count - 1, let belowCarte: Carte = grille[x+1][y], belowCarte.numero == carte.numero {
                    scoreNul = true
                }
                if y > 0, let leftCarte: Carte = grille[x][y-1], leftCarte.numero == carte.numero {
                    scoreNul = true
                }
                if y < grille[x].count - 1, let rightCarte: Carte = grille[x][y+1], rightCarte.numero == carte.numero {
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

    mutating func setCarte(ligne: Int, col: Int, carte: Carte) {
        guard ligne >= 0 && ligne < grille.count && col >= 0 && col < grille[ligne].count else {
            fatalError("Indices hors limites")
        }
        grille[ligne][col] = carte
    }
}

struct IA: ProtocolJoueur {
    private var grille: [[Carte?]]
    var nom: String
    var score: Int

    // Initialiseur du joueur
    // - Paramètres :
    //   - nom : Nom du joueur.
    //   - tailleGrille : Taille de la grille carrée à créer.
    init(nom: String, tailleGrille: Int) {
        self.nom = nom
        self.score = 0
        self.grille = Array(repeating: Array(repeating: nil, count: tailleGrille), count: tailleGrille)
    }

    mutating func retirerCarte(ligne: Int, col: Int) {
        guard ligne >= 0 && ligne < grille.count && col >= 0 && col < grille[ligne].count else {
            fatalError("Indices hors limites")
        }
        self.grille[ligne][col] = nil
    }

    // Trouve la première position vide dans la grille
    // - Retour : Coordonnées de la première case vide sous forme de tuple (Int, Int).
    // - Préconditions : La grille doit contenir au moins une case vide.
    func getPositionVide() -> (Int, Int) {
        var ligne: Int = 0
        var col: Int = 0
        var positionVide: (Int, Int)? = nil
        
        while ligne < grille.count && positionVide == nil {
            col = 0
            while col < grille.count && positionVide == nil {
                if grille[ligne][col] == nil {
                    positionVide = (ligne, col)
                }
                col += 1
            }
            ligne += 1
        }
        
        if let positionVide: (Int, Int) = positionVide {
            return positionVide
        } else {
            fatalError("Pas de position vide")
        }
    }

    // Insère une carte dans la grille selon une direction donnée
    // - Paramètres :
    //   - carte : La carte à insérer.
    //   - direction : La direction dans laquelle insérer ("haut", "bas", "gauche", "droite").
    //   - ligne, col : Coordonnées où insérer la carte.
    // - Préconditions : 
    //   - `direction` doit être l'une des valeurs valides.
    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int) {

        guard ligne >= 0 && ligne < grille.count && col >= 0 && col < grille[ligne].count else {
            fatalError("Indices hors limites")
        }
        
        switch direction {
            case "haut":
                for i: Int in stride(from: ligne, to: grille.count-1, by: 1) {
                    grille[i][col] = grille[i+1][col]
                }
                grille[grille.count-1][col] = carte
            case "bas":
                for i: Int in stride(from: ligne, to: 0, by: -1) {
                    grille[i][col] = grille[i-1][col]
                }
                grille[0][col] = carte
            case "gauche":
                for i: Int in stride(from: col, to: grille.count-1, by: 1) {
                    grille[ligne][i] = grille[ligne][i+1]
                }
                grille[ligne][grille.count-1] = carte
            case "droite":
                for i: Int in stride(from: col, to: 0, by: -1) {
                    grille[ligne][i] = grille[ligne][i-1]
                }
                grille[ligne][0] = carte
            default:
                fatalError("direction invalide")
        }
    }

    func getCarte(ligne: Int, col: Int) -> Carte? {
        return grille[ligne][col]
    }

    // Calcule le score du joueur en fonction des cartes dans la grille
    // - Préconditions : Toutes les cartes dans la grille doivent être valides (non nulles).
    mutating func calculerScore() {
        var score: Int = 0
        
        for x: Int in 0..<grille.count {
            for y: Int in 0..<grille[x].count {
                guard let carte: Carte = grille[x][y] else {
                    fatalError("Carte invalide")
                }
                var scoreNul: Bool = false
                
                if x > 0, let aboveCarte: Carte = grille[x-1][y], aboveCarte.numero == carte.numero {
                    scoreNul = true
                }
                if x < grille.count - 1, let belowCarte: Carte = grille[x+1][y], belowCarte.numero == carte.numero {
                    scoreNul = true
                }
                if y > 0, let leftCarte: Carte = grille[x][y-1], leftCarte.numero == carte.numero {
                    scoreNul = true
                }
                if y < grille[x].count - 1, let rightCarte: Carte = grille[x][y+1], rightCarte.numero == carte.numero {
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

    mutating func setCarte(ligne: Int, col: Int, carte: Carte) {
        guard ligne >= 0 && ligne < grille.count && col >= 0 && col < grille[ligne].count else {
            fatalError("Indices hors limites")
        }
        grille[ligne][col] = carte
    }

    // Done
    func choisirCarteGrille() -> (Int, Int) {
        var candidates: [(Int, Int)] = [(Int, Int)]()
        
        for row in grille.indices {
            for col in grille[row].indices where (grille[row][col] != nil && grille[row][col]!.estRetournée != true) {
                candidates.append((row, col))
            }
        }
        
        guard !candidates.isEmpty else {
            fatalError("La grille ne contient aucune carte")
        }

        // Prendre une carte aléatoire donc x,y != 0 et x,y != grille.count-1
        let nonEdgeCandidates = candidates.filter { (row, col) in
            return row != 0 && row != grille.count - 1 && col != 0 && col != grille.count - 1
        }
        
        if !nonEdgeCandidates.isEmpty {
            return nonEdgeCandidates.randomElement()!
        }

        // Sinon on prend une carte aléatoire d'un bord
        let edgeCandidates = candidates.filter { (row, col) in
            return row == 0 || row == grille.count - 1 || col == 0 || col == grille.count - 1
        }
        
        if !edgeCandidates.isEmpty {
            return edgeCandidates.randomElement()!
        }

        // Sinon d'un coin
        let cornerCandidates = candidates.filter { (row, col) in
            return (row == 0 && col == 0) || (row == 0 && col == grille.count - 1) || (row == grille.count - 1 && col == 0) || (row == grille.count - 1 && col == grille.count - 1)
        }
        
        return cornerCandidates.randomElement()!
    }
    
    
    func obtenirNumerosDeMesCartes() -> [Int] {
        var numeros: [Int] = []
        for row in grille {
            for carte in row {
                if let carte = carte {
                    numeros.append(carte.numero)
                }
            }
        }
        return numeros
    }

    func choisirCarteCentre(centre: [Carte?]) -> Int {
        // Filter out nil cards first
        let validCards = centre.compactMap { $0 }
        guard !validCards.isEmpty else { 
            fatalError("Le centre ne peut pas être vide lorsque cette méthode est appelée")
        }

        // Si une ou des carte est dans notre jeu, on prend la carte donc le numéro est dans notre jeu avec le numéro le plus faible
        // sinon on prend la carte avec le numéro le plus faible
        
        // Assuming we have a method or property to get our cards' numbers
        let mesNumeros = self.obtenirNumerosDeMesCartes()
        
        // Filter the valid cards to find those that are in our set of numbers
        let cartesDansNotreJeu = validCards.filter { mesNumeros.contains($0.numero) }
        
        if let carte = cartesDansNotreJeu.min(by: { $0.numero < $1.numero }) {
            return carte.numero
        } else {
            // If no cards match our set, return the card with the lowest number
            return validCards.min(by: { $0.numero < $1.numero })!.numero
        }
    }

    func choisirInsertionCarte(carte: Carte, haut: Bool, bas: Bool, gauche: Bool, droite: Bool) -> String {
        // Crée une liste des directions actives avec leur nom
        let directions = [
            (haut, "haut"),
            (bas, "bas"),
            (gauche, "gauche"),
            (droite, "droite")
        ]
        
        // Filtre et transforme en tableau de noms valides
        let directionsValides: [String] = directions.filter { $0.0 }.map { $0.1 }

        // On teste toutes les possibilité d'insertion de la carte avec self.insererCarte(), on teste le score et on garde la direction qui donne le meilleur score
        var meilleurScore = Int.max
        var meilleureDirection = directionsValides.first!

        for direction in directionsValides {
            let copieGrille = self.grille
            var copieSelf = self
            copieSelf.grille = copieGrille
            let (l,c) = copieSelf.getPositionVide()
            copieSelf.insererCarte(carte: carte, direction: direction, ligne: l, col: c) 
            copieSelf.calculerScore()
            if copieSelf.score < meilleurScore {
                meilleurScore = copieSelf.score
                meilleureDirection = direction
            }
        }

        // Retourne la direction qui donne le meilleur score
        return meilleureDirection
    }
}
//Protocol du type Joueur
protocol ProtocolJoueur {
    var nom: String { get set }
    var score: Int { get set }
    var grille: [[Carte?]] { get set }

    mutating func retirerCarte(x: Int, y: Int)
    func getPositionVide() -> (Int, Int)
    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int)
    func getCarte(x: Int, y: Int) -> Carte?
}

//Structure du type Joueur
struct Joueur: ProtocolJoueur {
    var grille: [[Carte?]]

    var nom: String

    var score: Int

    init(nom: String, tailleGrille : Int){
        self.nom = nom
        self.score = 0 //Initialisation du score
        self.grille = Array(repeating: Array(repeating: nil, count: tailleGrille), count: tailleGrille)
    }

    mutating func retirerCarte(x: Int, y: Int) {
        self.grille[x][y] = nil //Supprime la carte de la grille.
    }

    func getPositionVide() -> (Int, Int) {
        var x: Int = 0
        var y: Int = 0
        var positionVide: (Int, Int)? = nil
        
        while x < grille.count && positionVide == nil {
            y = 0 // Réinitialiser y pour chaque nouvelle ligne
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

    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int) {
        switch direction {
            case "haut":
                //décaler les cartes pour insérer la carte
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
                fatalError("Invalid direction provided to insererCarte")
        }
    }

    func getCarte(x: Int, y: Int) -> Carte? {
        return grille[x][y]
    }

    mutating func calculerScore() {
        var score: Int = 0
        
        for x: Int in 0..<grille.count {
            for y: Int in 0..<grille[x].count {
                let carte: Carte = grille[x][y]!
                var scoreNul: Bool = false
                
                // Check above
                if x > 0, let aboveCarte: Carte = grille[x-1][y], aboveCarte.numero == carte.numero {
                    scoreNul = true
                }
                // Check below
                if x < grille.count - 1, let belowCarte: Carte = grille[x+1][y], belowCarte.numero == carte.numero {
                    scoreNul = true
                }
                // Check left
                if y > 0, let leftCarte = grille[x][y-1], leftCarte.numero == carte.numero {
                    scoreNul = true
                }
                // Check right
                if y < grille[x].count - 1, let rightCarte: Carte = grille[x][y+1], rightCarte.numero == carte.numero {
                    scoreNul = true
                }
                
                if !scoreNul {
                    score += carte.numero
                }
            }
        }
        
        self.score = score
    }
}
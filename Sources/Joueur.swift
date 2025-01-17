protocol ProtocolJoueur {
    var nom: String { get }
    var score: Int { get set }

    mutating func retirerCarte(x: Int, y: Int)
    func getPositionVide() -> (Int, Int)
    mutating func insererCarte(carte: Carte, direction: String, ligne: Int, col: Int)
    func getCarte(ligne: Int, col: Int) -> Carte?
    mutating func calculerScore()
    mutating func setCarte(ligne: Int, col: Int, carte: Carte)
}

struct Joueur: ProtocolJoueur {
    private var grille: [[Carte?]]

    var nom: String

    var score: Int

    init(nom: String, tailleGrille : Int){
        self.nom = nom
        self.score = 0
        self.grille = Array(repeating: Array(repeating: nil, count: tailleGrille), count: tailleGrille)
    }

    mutating func retirerCarte(x: Int, y: Int) {
        guard x >= 0 && x < grille.count && y >= 0 && y < grille[x].count else {
            fatalError("Indices hors limites")
        }
        self.grille[x][y] = nil
    }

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

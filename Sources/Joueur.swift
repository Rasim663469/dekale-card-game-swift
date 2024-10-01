protocol JoueurProtocol {
    var nom: String { get set }
    var score: Int { get set }
    var tailleGrille: Int { get set }
    var plateau: Plateau { get set }

    mutating func ajouterCarte(x: Int, y: Int, carte: Carte)
}

struct Joueur: JoueurProtocol {
    var nom: String
    var tailleGrille: Int
    var score: Int
    var plateau: Plateau

    init(nom: String, tailleGrille: Int) {
        self.nom = nom
        self.tailleGrille = tailleGrille
        self.plateau = Plateau(taille: tailleGrille)
        self.score = 0
    }

    mutating func ajouterCarte(x: Int, y: Int, carte: Carte) {
        self.plateau.ajouterCarte(x: x, y: y, carte: carte)  
    }
}
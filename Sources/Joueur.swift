protocol ProtocolJoueur {
    var nom: String { get set }
    var score: Int { get set }
    var grille: Grille { get set }
}

struct Joueur: ProtocolJoueur {
    var grille: Grille

    var nom: String

    var score: Int

    init(nom: String, tailleGrille : Int){
        self.nom = nom
        self.score = 0 //Initialisation du score
        self.grille = Grille(tailleGrille: tailleGrille)
    }
}
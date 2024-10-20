protocol ProtocolGrille {
    var grilleJoueur: [[Carte?]] { get set }
}

struct Grille: ProtocolGrille {
    var grilleJoueur: [[Carte?]]

    init(tailleGrille: Int){
        self.grilleJoueur = Array(repeating: Array(repeating: nil, count: tailleGrille), count: tailleGrille)
    }
}
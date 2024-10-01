protocol PartieProtocol {

    //Fonctions en entrée du init
    var tailleGrille: Int { get set }
    var nombreDeJoueur: Int { get set }
    var joueurs: [Joueur] { get set }

    var paquet: Paquet { get set }
    var centre: [Carte?] { get set }

}

struct Partie: PartieProtocol {

    var tailleGrille: Int
    var nombreDeJoueur: Int
    var joueurs: [Joueur]

    var centre: [Carte?]
    var paquet: Paquet

    init(tailleGrille: Int, nombreDeJoueur: Int, joueurs: [Joueur]){
        self.tailleGrille = tailleGrille
        self.nombreDeJoueur = nombreDeJoueur
        self.joueurs = joueurs

        self.centre = Array(repeating: nil, count: nombreDeJoueur) //Créé un tableau fixe de n case vide
        self.paquet = Paquet()
    }


}
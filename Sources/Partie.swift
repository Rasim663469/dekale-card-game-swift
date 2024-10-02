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

    init(){
        self.tailleGrille = demanderTailleGrille()
        self.nombreDeJoueur = demanderNombreJoueur()
        self.joueurs = []

        self.centre = Array(repeating: nil, count: nombreDeJoueur) //Créé un tableau fixe de n case vide
        self.paquet = Paquet() //Création du paquet de carte

        créationDesJoueurs() //Création des joueurs
    }

    mutating func créationDesJoueurs(){
        let noms: [String] = demanderNomJoueurs(nombreDeJoueur: nombreDeJoueur)
        for nom: String in noms{
            let joueur: Joueur = Joueur(nom: nom)
            self.joueurs.append(joueur)
        }
    }


}
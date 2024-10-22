protocol PartieProtocol {
    var tailleGrille: Int { get set }
    var nombreDeJoueur: Int { get set }
    var joueurs: [Joueur] { get set }
    var grilles: [GrilleImpl] { get set } // Ajout des grilles pour chaque joueur
    var paquet: Paquet { get set }
    var centre: [Carte?] { get set }

    mutating func créationDesJoueurs()
    mutating func distributionDesCartes()
}

struct Partie: PartieProtocol {

    var tailleGrille: Int
    var nombreDeJoueur: Int
    var joueurs: [Joueur]
    var grilles: [GrilleImpl] // Ajout des grilles

    var centre: [Carte?]
    var paquet: Paquet

    init(){
        self.tailleGrille = demanderTailleGrille()
        self.nombreDeJoueur = demanderNombreJoueur()
        self.joueurs = []
        self.grilles = [] // Initialisation des grilles vides

        self.centre = Array(repeating: nil, count: nombreDeJoueur) //Créé un tableau fixe de n case vide
        self.paquet = Paquet() //Création du paquet de carte

        créationDesJoueurs() //Création des joueurs
        distributionDesCartes() //Distribue les cartes aux joueurs
    }

    mutating func créationDesJoueurs(){
        let noms: [String] = demanderNomJoueurs(nombreDeJoueur: nombreDeJoueur)
        for nom: String in noms{
            let joueur: Joueur = Joueur(nom: nom, tailleGrille: tailleGrille)
            self.joueurs.append(joueur)
        }
    }

    mutating func distributionDesCartes(){
        for index: Int in joueurs.indices{
            for i: Int in 0..<tailleGrille{
                for j: Int in 0..<tailleGrille{
                    joueurs[index].grille.grilleJoueur[i][j] = paquet.cartes.popLast()
                }
            }
        }
    }


}
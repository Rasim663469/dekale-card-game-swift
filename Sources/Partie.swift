protocol PartieProtocol {

    //Fonctions en entrée du init
    var tailleGrille: Int { get set }
    var nombreDeJoueur: Int { get set }
    var joueurs: [Joueur] { get set }

    var paquet: Paquet { get set }
    var centre: [Carte?] { get set }

    mutating func start()
    mutating func créationDesJoueurs()
    mutating func distributionDesCartes()
    func afficherGrilles()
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
        self.paquet = Paquet(nombreDeJoueur: nombreDeJoueur) //Création du paquet de carte
    }

    mutating func start() {
        
        créationDesJoueurs()
        distributionDesCartes() //Distribue les cartes aux joueurs
        afficherGrilles() //Affiche la grille de tous les joueurs

        /*
        Logique du jeu

        *** Etape "qui commence ?" ***
        
        Demande à chaque joueur de retourner une carte : i j exemple : 0 2
        et met cette carte au centre suivant l'ordre par défaut : (1,2,3,..)

        L'ordre des joueurs est gérer dans le tableau joueurs : [Joueur]

        si qlq à une carte + petite, il commence (exemple avec joueur 2) et on change l'ordre : (2,3,..,1)
        Sinon les joueurs avec le num minimum pioche une carte jusqu'à ce qu'un est la plus petite
        Si la pioche est vide : on clear les grilles et on reset la picohe, on repasse à l'étape distribution des cartes

        

        *** Etape jeu ***

        Boucle qui tourne pour tailleGrille * tailleGrille 

            Affiche la grille de tous
            
            Boucle pour chaque joueur
                Affiche sa grille
                demande la carte choisie
                pose la carte au centre

            Affiche la grille de tous

            boucle pour chaque joueur
                demande de choisir une carte
                montrer les emplacements possibles
                    
                      ↓
                    1 2 X
                    8 7 2
                  → 1   X ←
                      ↑

                demander un emplacement (haut, bas, gauche, droite) (entre 2 et 4 possibilités)
                inserer carte

        boucle pour chaque joueur
            Calcule et affiche score
        
        Donne le classement

        */
    }

    mutating func créationDesJoueurs() {
        let noms: [String] = demanderNomJoueurs(nombreDeJoueur: nombreDeJoueur)
        for nom: String in noms{
            let joueur: Joueur = Joueur(nom: nom, tailleGrille: tailleGrille)
            self.joueurs.append(joueur)
        }
    }

    mutating func distributionDesCartes() {
        for index: Int in joueurs.indices{
            for i: Int in 0..<tailleGrille{
                for j: Int in 0..<tailleGrille{
                    joueurs[index].grille.grilleJoueur[i][j] = paquet.cartes.popLast() //Mettre ca dans une fonction dans Paquet
                }
            }
        }
    }

    func afficherGrilles() {
        for joueur: Joueur in joueurs{
            afficherGrilleJoueur(joueur: joueur)   
        }
    }


}
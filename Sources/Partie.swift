protocol PartieProtocol {
    var tailleGrille: Int { get set }
    var nombreDeJoueur: Int { get set }
    var joueurs: [Joueur] { get set }
    var grilles: [GrilleImpl] { get set } // Ajout des grilles pour chaque joueur
    var paquet: Paquet { get set }
    var centre: [Carte?] { get set }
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

        self.centre = Array(repeating: nil, count: nombreDeJoueur) // Création du tableau de cartes centrales
        self.paquet = Paquet()
    }

    mutating func créationDesJoueurs(){
        let noms: [String] = demanderNomJoueurs(nombreDeJoueur: nombreDeJoueur)
        for nom: String in noms{
            let joueur: Joueur = Joueur(nom: nom)
            self.joueurs.append(joueur)
        }
    }

    // Nouvelle fonction pour initialiser et afficher les grilles
    mutating func initialiserEtAfficherGrilles() {
        // Créer des grilles pour chaque joueur
        for _ in joueurs {
            let grille = GrilleImpl(taille: tailleGrille)
            grilles.append(grille)
        }
        
        // Appel de la fonction afficherGrilles pour afficher les grilles des joueurs
        afficherGrilles(joueurs: joueurs, grilles: grilles)
    }
}

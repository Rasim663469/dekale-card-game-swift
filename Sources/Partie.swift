/**
 Protocole définissant les méthodes et propriétés nécessaires pour gérer une partie.
 */
protocol PartieProtocol {

    /// Taille de la grille de jeu.
    var tailleGrille: Int { get set }
    
    /// Nombre de joueurs participant à la partie.
    var nombreDeJoueur: Int { get set }
    
    /// Liste des joueurs participant à la partie.
    var joueurs: [Joueur] { get set }

    /// Paquet de cartes utilisé dans la partie.
    var paquet: Paquet { get set }
    
    /// Cartes placées au centre du jeu.
    var centre: [Carte?] { get set }

    /// Démarre la partie.
    mutating func start()
    
    /// Crée les joueurs pour la partie.
    mutating func créationDesJoueurs()
    
    /// Distribue les cartes aux joueurs.
    mutating func distributionDesCartes()
    
    /// Affiche les grilles de tous les joueurs.
    func afficherGrilles()
    
    /// Permet aux joueurs de sélectionner une carte.
    mutating func selectionCarte()
    
    /// Détermine l'ordre des joueurs en fonction des cartes sélectionnées.
    mutating func determineOrdre()
    
    /// Permet aux joueurs de prendre une carte du centre.
    mutating func prendreCarte()
    
    /// Change l'ordre des joueurs pour le tour suivant.
    mutating func changeOrdre()
}

/**
 Structure représentant une partie de jeu, conforme au protocole PartieProtocol.
 */
struct Partie: PartieProtocol {

    var tailleGrille: Int
    var nombreDeJoueur: Int
    var joueurs: [Joueur]
    var centre: [Carte?]
    var paquet: Paquet

    /**
     Initialisation de la partie avec les paramètres demandés à l'utilisateur.
     */
    init(){
        self.tailleGrille = demanderTailleGrille()
        self.nombreDeJoueur = demanderNombreJoueur()
        self.joueurs = []
        self.centre = Array(repeating: nil, count: nombreDeJoueur)
        self.paquet = Paquet(nombreDeJoueur: nombreDeJoueur)
    }

    /**
     Démarre la partie en créant les joueurs, distribuant les cartes et gérant les tours de jeu.
     */
    mutating func start() {
        créationDesJoueurs()
        distributionDesCartes()
        selectionCarte()
        determineOrdre()
        prendreCarte()

        let totalIterations: Int = tailleGrille * tailleGrille - 1
        for _: Int in 0..<totalIterations {
            changeOrdre()
            selectionCarte()
            prendreCarte()
        }

        for index: Int in joueurs.indices {
            joueurs[index].calculerScore()
            printScore(joueur: joueurs[index])
        }

        print("Game over :)")
    }

    /**
     Crée les joueurs en demandant leurs noms à l'utilisateur.
     */
    mutating func créationDesJoueurs() {
        let noms: [String] = demanderNomJoueurs(nombreDeJoueur: nombreDeJoueur)
        for nom: String in noms{
            let joueur: Joueur = Joueur(nom: nom, tailleGrille: tailleGrille)
            self.joueurs.append(joueur)
        }
    }

    /**
     Distribue les cartes du paquet aux joueurs en remplissant leurs grilles.
     */
    mutating func distributionDesCartes() {
        for index: Int in joueurs.indices{
            for i: Int in 0..<tailleGrille{
                for j: Int in 0..<tailleGrille{
                    joueurs[index].grille[i][j] = paquet.piocher() 
                }
            }
        }
    }

    /**
     Affiche les grilles de tous les joueurs.
     */
    func afficherGrilles() {
        for joueur: Joueur in joueurs{
            afficherGrilleJoueur(joueur: joueur)   
        }
    }

    /**
     Permet aux joueurs de sélectionner une carte de leur grille et la place au centre.
     */
    mutating func selectionCarte() {
        for index: Int in joueurs.indices {
            let joueur: Joueur = joueurs[index]
            afficherGrilleJoueur(joueur: joueur)

            var carte: Carte
            repeat {
                let (x, y): (Int, Int) = demanderCarteGrille(joueur: joueur, tailleDeGrille: tailleGrille)
                carte = joueurs[index].getCarte(x: x - 1, y: y - 1)!
                if carte.estRetournée {
                    printColor("Carte déjà retournée", color: "red")
                }
                else {
                    joueurs[index].retirerCarte(x: x - 1, y: y - 1)
                }
            } while carte.estRetournée
            carte.retourne()
            printCarte(joueur: joueur , carte: carte)
            centre[index] = carte
        }
    }

    /**
     Détermine l'ordre des joueurs en fonction des cartes sélectionnées et réarrange la liste des joueurs.
     */
    mutating func determineOrdre() {
        var listeNum: [Int] = []
        for carte: Carte? in centre {
            listeNum.append(carte!.numero)
        }
        let minNumero: Int = listeNum.min()!
        var indicesMin: [Int] = []
        for (index, numero) in listeNum.enumerated() {
            if numero == minNumero {
                indicesMin.append(index)
            }
        }
        var indice: Int = indicesMin[0]
        if indicesMin.count > 1 {
            indice = indicesMin.randomElement()!
        }
        let joueursAvant: [Joueur] = Array(joueurs[0..<indice])
        let joueursApres: [Joueur] = Array(joueurs[indice..<joueurs.count])
        joueurs = joueursApres + joueursAvant
        afficherPremierJoueur(joueur: joueurs[0])
    }

    /**
     Permet aux joueurs de prendre une carte du centre et de l'insérer dans leur grille.
     */
    mutating func prendreCarte(){
        var listeNum : [Int?] = []
        for carte: Carte? in centre {
            listeNum.append(carte!.numero)
        }
        var indexJoueur: Int = 0
        for var joueur: Joueur in joueurs {
            afficherCentre(centre: self.centre)
            let numCarte: Int = demanderCarteCentre(joueur: joueur, centre: listeNum)
            let indice: Int = listeNum.firstIndex(of: numCarte)!
            let carte: Carte = centre[indice]!
            self.centre[indice] = nil
            listeNum[indice] = nil
            let(ligne, col) = joueur.getPositionVide()
            var haut: Bool = true, bas: Bool = true, gauche: Bool = true, droite: Bool = true
            if ligne == 0 { bas = false }
            else if ligne == tailleGrille - 1 { haut = false }
            if col == 0 { droite = false }
            else if col == tailleGrille - 1 { gauche = false }
            afficheGrilleAvecFleches(grille: joueur.grille, ligne: ligne, col: col, haut: haut, bas: bas, gauche: gauche, droite: droite)
            let direction: String = demanderDirection(nom: joueur.nom, haut: haut, bas: bas, gauche: gauche, droite: droite)
            joueur.insererCarte(carte: carte, direction: direction, ligne: ligne, col: col)
            afficherGrilleJoueur(joueur: joueur)
            joueurs[indexJoueur] = joueur
            indexJoueur += 1
        }
    }

    /**
     Change l'ordre des joueurs pour le tour suivant en déplaçant le premier joueur à la fin de la liste.
     */
    mutating func changeOrdre() {
        let joueur: Joueur = joueurs.removeFirst()
        joueurs.append(joueur)
    }
}
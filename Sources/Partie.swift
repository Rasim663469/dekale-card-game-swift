protocol PartieProtocol {
    // La taille de la grille de jeu
    var tailleGrille: Int { get }
    
    // Le nombre de joueurs participant à la partie
    var nombreDeHumain: Int { get }

    var nombreDeIA: Int { get }

    // Lance la partie
    mutating func start()
}

// Structure représentant une partie de jeu, conforme au protocole PartieProtocol
struct Partie: PartieProtocol {
    // La taille de la grille de jeu
    var tailleGrille: Int
    
    // Le nombre de joueurs participant à la partie
    var nombreDeJoueur: Int
    
    // Liste des joueurs participant à la partie
    // joueurs.count == nombreDeJoueur
    private var joueurs: [ProtocolJoueur]
    
    // Les cartes au centre de la table
    // centre.count == nombreDeJoueur 
    private var centre: [Carte?]
    
    // Le paquet de cartes utilisé dans la partie
    private var paquet: Paquet

    var nombreDeIA: Int

    var nombreDeHumain: Int

    // Initialisation de la partie
    init(){
        self.tailleGrille = demanderTailleGrille()
        (self.nombreDeHumain,self.nombreDeIA) = demanderNombreJoueur()
        self.nombreDeJoueur = self.nombreDeHumain + self.nombreDeIA
        self.joueurs = Array(repeating: Joueur(nom: "", tailleGrille: tailleGrille), count: nombreDeJoueur)
        self.centre = Array(repeating: nil, count: nombreDeJoueur)
        self.paquet = Paquet(nombreDeJoueur: nombreDeJoueur)
    }

    // Méthode pour démarrer la partie
    mutating func start() {
        créationDesJoueurs()
        distributionDesCartes()
        selectionCarte()
        determineOrdre()
        printOrdre(joueurs: joueurs)
        prendreCarte()

        let totalIterations: Int = tailleGrille * tailleGrille - 1
        for _ in 0..<totalIterations {
            changeOrdre()
            printOrdre(joueurs: joueurs)
            selectionCarte()
            prendreCarte()
        }

        for index: Int in joueurs.indices {
            joueurs[index].calculerScore()
            printScore(joueur: joueurs[index])
        }
    }

    // Méthode pour créer les joueurs
    mutating func créationDesJoueurs() {
        let noms: [String] = demanderNomJoueurs(nombreDeJoueur: nombreDeJoueur)
        for i: Int in 0..<nombreDeJoueur {
            joueurs[i].nom = noms[i]
        }
        for i: Int in 0..<nombreDeHumain {
            joueurs[i].nom = "AI_\(i + 1)"
        }
    }

    // Méthode pour distribuer les cartes aux joueurs
    mutating func distributionDesCartes() {
        for index: Int in joueurs.indices {
            for i: Int in 0..<tailleGrille {
                for j: Int in 0..<tailleGrille {
                    let carte: Carte = paquet.piocher()
                    joueurs[index].setCarte(ligne: i, col: j, carte: carte)
                }
            }
        }
    }

    // Méthode pour afficher les grilles des joueurs
    func afficherGrilles() {
        for joueur: ProtocolJoueur in joueurs {
            afficherGrilleJoueur(joueur: joueur, tailleGrille: tailleGrille)   
        }
    }

    // Méthode pour sélectionner une carte
    mutating func selectionCarte() {
        for index: Int in joueurs.indices {
            let joueur: ProtocolJoueur = joueurs[index]
            afficherGrilleJoueur(joueur: joueur, tailleGrille: tailleGrille)

            var carte: Carte
            repeat {
                let (x, y): (Int, Int) = demanderCarteGrille(joueur: joueur, tailleDeGrille: tailleGrille)
                carte = joueurs[index].getCarte(ligne: x - 1, col: y - 1)!
                if carte.estRetournée {
                    // Autorisé ?
                    printColor("Carte déjà retournée", color: "rouge")
                } else {
                    joueurs[index].retirerCarte(ligne: x - 1, col: y - 1)
                }
            } while carte.estRetournée
            carte.retourne()
            printCarte(joueur: joueur, carte: carte)
            centre[index] = carte
        }
    }

    // Méthode pour déterminer l'ordre des joueurs
    mutating func determineOrdre() {

        // On crée une liste des numéros des cartes du centre
        var listeNum: [Int] = Array(repeating: Int.max, count: nombreDeJoueur)
        for (index, carte) in centre.enumerated() {
            guard let carte: Carte = carte else {
                fatalError("Carte non définie")
            }
            listeNum[index] = carte.numero
        }

        // On détermine le numéro minimum
        var count: Int = 1
        var minNumero: Int = listeNum[0]
        var index: Int = 0
        for i: Int in 1..<listeNum.count {
            if listeNum[i] == minNumero {
                count += 1
            } else if listeNum[i] < minNumero {
                minNumero = listeNum[i]
                index = i
                count = 1
            }
        }

        // Si plusieurs jours on le numéro min, on en prend un au hasard
        if count > 1 {
            // Faut faire mieux
            let joueursAvecMinCarte: [ProtocolJoueur] = joueurs.enumerated().filter { listeNum[$0.offset] == minNumero }.map { $0.element }
            if let joueurChoisi: ProtocolJoueur = joueursAvecMinCarte.randomElement(),
               let newIndex: Array<ProtocolJoueur>.Index = joueurs.firstIndex(where: { $0.nom == joueurChoisi.nom }) {
                index = newIndex
            }
        }

        // Réarrange l'ordre de la liste en placant le joueur qui doit commencer en premier
        let joueursAvant: [ProtocolJoueur] = Array(joueurs[0..<index])
        let joueursApres: [ProtocolJoueur] = Array(joueurs[index..<joueurs.count])
        joueurs = joueursApres + joueursAvant
        afficherPremierJoueur(joueur: joueurs[0])
    }

    // Méthode pour prendre une carte du centre
    mutating func prendreCarte() {
        var listeNum: [Int?] = centre.map { $0!.numero }
        
        for (indexJoueur, var joueur) in joueurs.enumerated() {
            afficherCentre(centre: self.centre)
            let numCarte: Int = demanderCarteCentre(joueur: joueur, centre: listeNum)
            let indice: Int = listeNum.firstIndex(of: numCarte)!
            let carte: Carte = centre[indice]!
            self.centre[indice] = nil
            listeNum[indice] = nil
            
            let (ligne, col) = joueur.getPositionVide()
            var directions: (haut: Bool, bas: Bool, gauche: Bool, droite: Bool) = (haut: true, bas: true, gauche: true, droite: true)
            
            if ligne == 0 { directions.bas = false }
            else if ligne == tailleGrille - 1 { directions.haut = false }
            if col == 0 { directions.droite = false }
            else if col == tailleGrille - 1 { directions.gauche = false }
            
            afficheGrilleAvecFleches(joueur: joueur, tailleGrille: self.tailleGrille, ligne: ligne, col: col, haut: directions.haut, bas: directions.bas, gauche: directions.gauche, droite: directions.droite)
            let direction: String = demanderDirection(nom: joueur.nom, haut: directions.haut, bas: directions.bas, gauche: directions.gauche, droite: directions.droite)
            
            joueur.insererCarte(carte: carte, direction: direction, ligne: ligne, col: col)
            afficherGrilleJoueur(joueur: joueur, tailleGrille: tailleGrille)
            joueurs[indexJoueur] = joueur
        }
    }

    // Méthode pour changer l'ordre des joueurs
    mutating func changeOrdre() {
        let joueur: ProtocolJoueur = joueurs[0]

        for index: Int in 0..<joueurs.count - 1 {
            joueurs[index] = joueurs[index + 1]
        }

        joueurs[joueurs.count - 1] = joueur
    }
}

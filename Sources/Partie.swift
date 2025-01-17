protocol PartieProtocol {
    var tailleGrille: Int { get set }
    var nombreDeJoueur: Int { get set }
    var paquet: Paquet { get set }
    var centre: [Carte?] { get set }
    mutating func start()
    mutating func créationDesJoueurs()
    mutating func distributionDesCartes()
    func afficherGrilles()
    mutating func selectionCarte()
    mutating func determineOrdre()
    mutating func prendreCarte()
    mutating func changeOrdre()
}

struct Partie: PartieProtocol {
    var tailleGrille: Int
    var nombreDeJoueur: Int
    private var joueurs: [Joueur]
    var centre: [Carte?]
    var paquet: Paquet

    init(){
        self.tailleGrille = demanderTailleGrille()
        self.nombreDeJoueur = demanderNombreJoueur()
        self.joueurs = Array(repeating: Joueur(nom: "", tailleGrille: tailleGrille), count: nombreDeJoueur)
        self.centre = Array(repeating: nil, count: nombreDeJoueur)
        self.paquet = Paquet(nombreDeJoueur: nombreDeJoueur)
    }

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
    }

    mutating func créationDesJoueurs() {
        let noms: [String] = demanderNomJoueurs(nombreDeJoueur: nombreDeJoueur)
        for i: Int in 0..<nombreDeJoueur {
            joueurs[i].nom = noms[i]
        }
    }

    mutating func distributionDesCartes() {
        for index: Int in joueurs.indices{
            for i: Int in 0..<tailleGrille{
                for j: Int in 0..<tailleGrille{
                    let carte: Carte = paquet.piocher()
                    joueurs[index].setCarte(ligne: i, col: j, carte: carte)
                }
            }
        }
    }

    func afficherGrilles() {
        for joueur: Joueur in joueurs{
            afficherGrilleJoueur(joueur: joueur, tailleGrille: tailleGrille)   
        }
    }

    mutating func selectionCarte() {
        for index: Int in joueurs.indices {
            let joueur: Joueur = joueurs[index]
            afficherGrilleJoueur(joueur: joueur, tailleGrille: tailleGrille)

            var carte: Carte
            repeat {
                let (x, y): (Int, Int) = demanderCarteGrille(joueur: joueur, tailleDeGrille: tailleGrille)
                carte = joueurs[index].getCarte(ligne: x - 1, col: y - 1)!
                if carte.estRetournée {
                    printColor("Carte déjà retournée", color: "rouge")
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
            var directions = (haut: true, bas: true, gauche: true, droite: true)
            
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

    mutating func changeOrdre() {
        let joueur: Joueur = joueurs.removeFirst()
        joueurs.append(joueur)
    }
}

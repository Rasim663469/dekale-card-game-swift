// Protocole pour le type Paquet
// Définit les propriétés et méthodes nécessaires pour gérer un paquet de cartes.
protocol ProtocolPaquet {
    // Méthode pour piocher une carte du paquet
    // - Retourne: La carte piochée
    mutating func piocher() -> Carte
}

// Structure Paquet
// Implémente le protocole `ProtocolPaquet`, représentant un paquet de cartes mélangées.
struct Paquet: ProtocolPaquet {
    private var cartes: [Carte?]
    private var taillePaquet: Int
    private var indexHautDeLaPile: Int

    // Initialisation du paquet en fonction du nombre de joueurs
    // - Paramètre :
    //   - nombreDeJoueur : Nombre de joueurs dans la partie (2, 3 ou 4).
    init(nombreDeJoueur: Int) {
        // Détermine la taille du paquet selon le nombre de joueurs
        switch nombreDeJoueur {
            case 4:
                self.taillePaquet = 10
            case 3:
                self.taillePaquet = 8
            case 2:
                self.taillePaquet = 6
            default:
                fatalError("nombre de joueur invalide")
        }

        // Initialise le tableau des cartes avec des cases vides (nil)
        self.cartes = Array(repeating: nil, count: taillePaquet * taillePaquet)
        self.indexHautDeLaPile = 0          // Débute avec l'index au début du paquet

        for i: Int in 1...taillePaquet {
            for j: Int in 1...taillePaquet {
                let carte: Carte = Carte(numero: i)
                cartes[(i - 1) * taillePaquet + (j - 1)] = carte
            }
        }

        cartes.shuffle()
    }

    mutating func piocher() -> Carte {
        guard indexHautDeLaPile < cartes.count else {
            fatalError("Plus de cartes à piocher")
        }
        guard let carte: Carte = cartes[indexHautDeLaPile] else {
            fatalError("Carte invalide")
        }
        cartes[indexHautDeLaPile] = nil
        indexHautDeLaPile += 1
        return carte
    }
}

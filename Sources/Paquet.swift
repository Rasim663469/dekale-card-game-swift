protocol ProtocolPaquet {
    // Méthode pour piocher une carte du paquet
    // - Retourne: La carte piochée
    mutating func piocher() -> Carte
}

struct Paquet: ProtocolPaquet {
    private var cartes: [Carte?]
    private var taillePaquet: Int
    private var indexHautDeLaPile: Int

    init(nombreDeJoueur : Int) {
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

        self.cartes = Array(repeating: nil, count: taillePaquet * taillePaquet)
        self.indexHautDeLaPile = 0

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

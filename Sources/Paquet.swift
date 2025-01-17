protocol ProtocolPaquet {
    var cartes: [Carte?] { get set }
    var taillePaquet: Int { get set }
    var indexHautDeLaPile: Int { get set }

    mutating func piocher() -> Carte?
}

struct Paquet: ProtocolPaquet {
    var cartes: [Carte?]
    var taillePaquet: Int
    var indexHautDeLaPile: Int

    init(nombreDeJoueur : Int) {
        switch nombreDeJoueur {
            case 4:
                self.taillePaquet = 10
            case 3:
                self.taillePaquet = 8
            case 2:
                self.taillePaquet = 6
            default:
                self.taillePaquet = 0
        }

        self.cartes = Array(repeating: nil, count: taillePaquet * taillePaquet)
        self.indexHautDeLaPile = 0

        // Boucle pour créer un paquet de cartes
        for i: Int in 1...taillePaquet {
            for j: Int in 1...taillePaquet {
                let carte: Carte = Carte(numero: i)  // Création de l'objet Carte
                cartes[(i - 1) * taillePaquet + (j - 1)] = carte  // Ajout de la carte au tableau
            }
        }

        cartes.shuffle() // Mélange des cartes
    }

    mutating func piocher() -> Carte? {
        if indexHautDeLaPile < cartes.count {
            let carte: Carte? = cartes[indexHautDeLaPile]
            cartes[indexHautDeLaPile] = nil
            indexHautDeLaPile += 1
            return carte
        }
        return nil
    }
}
protocol ProtocolPaquet {
    var cartes: [Carte] { get set }
    var taillePaquet: Int { get set }

    mutating func piocher() -> Carte?
}

struct Paquet: ProtocolPaquet {
    var cartes: [Carte] = [] 
    var taillePaquet: Int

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

        // Boucle pour créer un paquet de cartes
        for i: Int in 1...taillePaquet {
            for _ in 1...taillePaquet {
                let carte: Carte = Carte(numero: i)  // Création de l'objet Carte
                cartes.append(carte)  // Ajout de la carte au tableau
            }
        }

        cartes.shuffle() // Mélange des cartes
    }

    mutating func piocher() -> Carte?{
        return cartes.popLast()
    }
}
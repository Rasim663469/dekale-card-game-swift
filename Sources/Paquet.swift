protocol ProtocolPaquet {
    var cartes: [Carte] { get set }
}

struct Paquet: ProtocolPaquet {
    var cartes: [Carte] = []  // Initialisation du tableau

    init() {
        //A adapter suivant le nombre de joueur dans la boucle

        // Boucle pour créer un paquet de cartes
        for i: Int in 1...10 {
            for _ in 1...10 {
                let carte: Carte = Carte(numero: i)  // Création de l'objet Carte
                cartes.append(carte)  // Ajout de la carte au tableau
            }
        }

        cartes.shuffle() // Mélange des cartes
    }
}
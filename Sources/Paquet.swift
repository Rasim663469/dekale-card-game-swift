import Foundation

protocol PaquetProtocol {
    var taille: Int { get set }     //Nombre de paquet de 10 cartes : nombre de carte = taille*10
    var cartes: [Carte] { get set } //Liste des cartes dans le paquet

    func getCarte(n: Int) -> Carte //Retourne la carte à la n ème position de la liste
}

struct Paquet: PaquetProtocol {
    var cartes: [Carte]
    var taille: Int

    init(taille: Int) {
        self.taille = taille
        self.cartes = []  // Initialisation d'une liste vide pour stocker les cartes

        // Création des cartes dans le paquet
        for nombre: Int in 1...10 {
            for _ in 1...taille {
                let carte: Carte = Carte(numero: nombre)
                self.cartes.append(carte)
            }
        }

        cartes.shuffle()    // Mélange des cartes
    }

    func getCarte(n: Int) -> Carte {
        return cartes[n]
    }

}

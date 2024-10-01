import Foundation

protocol PlateauProtocol {
    var taille: Int { get set }
    var cartes: [[Carte]] { get set }

    mutating func ajouterCarte(x: Int, y: Int, carte: Carte)
}


struct Plateau: PlateauProtocol{
    var taille: Int
    var cartes: [[Carte]]

    init(taille: Int){
        self.taille = taille
        self.cartes = []
    }

    mutating func ajouterCarte(x: Int, y: Int, carte: Carte) {
        self.cartes[x][y] = carte
    }
}

import Foundation

protocol PlateauProtocol {
    var taille: Int { get set }
    var cartes: [[Carte?]] { get set }  // Utilisation de [[Carte?]] pour permettre les cases vides

    mutating func ajouterCarte(x: Int, y: Int, carte: Carte)
    func afficherPlateau()
}

struct Plateau: PlateauProtocol {
    var taille: Int
    var cartes: [[Carte?]]  // On utilise des cartes optionnelles (nil si la case est vide)

    init(taille: Int) {
        self.taille = taille
        // Initialise une grille de taille x taille avec des valeurs nil (cases vides)
        self.cartes = Array(repeating: Array(repeating: nil, count: taille), count: taille)
    }

    mutating func ajouterCarte(x: Int, y: Int, carte: Carte) {
        // Vérifie si les indices sont dans les limites
        guard x >= 0 && x < taille && y >= 0 && y < taille else {
            print("Indices hors limites")
            return
        }
        // Ajoute la carte à la position spécifiée
        self.cartes[x][y] = carte
    }

    func afficherPlateau() {

        for i: Int in 0..<taille {
            for j: Int in 0..<taille {
                let carte: Carte? = cartes[i][j]

                if (carte?.estRetournee == false) {
                    print("X ", terminator: " ")
                }

                else {
                    if carte?.numero == 10 {
                        print("10", terminator: " ")

                    }
                    else {
                        print("\(cartes[i][j]!.numero) ", terminator: " ")
                    }
                }
                
            }
            print("")
        }

        print("")
    }
}

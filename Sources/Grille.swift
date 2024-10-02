// Protocole pour la grille
protocol Grille {
    var cartes: [[Carte?]] { get set }
    
    // Méthodes pour gérer les cartes dans la grille
    mutating func placerCarte(_ carte: Carte, àLigne ligne: Int, colonne: Int) -> Bool
    mutating func retournerCarte(àLigne ligne: Int, colonne: Int) -> Carte?
    func description() -> String
}
struct GrilleImpl: Grille {
    var cartes: [[Carte?]]

    // Initialisateur pour créer une grille de taille spécifiée
    init(taille: Int) {
        cartes = Array(repeating: Array(repeating: nil, count: taille), count: taille)
    }
    
    // Placer une carte à une position spécifique dans la grille
    mutating func placerCarte(_ carte: Carte, àLigne ligne: Int, colonne: Int) -> Bool {
        guard ligne >= 0, ligne < cartes.count, colonne >= 0, colonne < cartes[ligne].count else {
            print("Erreur: position hors de la grille.")
            return false
        }
        cartes[ligne][colonne] = carte
        return true
    }

    // Retourner une carte à une position spécifique dans la grille
    mutating func retournerCarte(àLigne ligne: Int, colonne: Int) -> Carte? {
        guard ligne >= 0, ligne < cartes.count, colonne >= 0, colonne < cartes[ligne].count else {
            print("Erreur: position hors de la grille.")
            return nil
        }
        
        if var carte = cartes[ligne][colonne] {
            carte.retourner() // Appeler la méthode pour retourner la carte
            cartes[ligne][colonne] = carte
            return carte
        }
        
        return nil
    }

    // Méthode pour obtenir une description de l'état de la grille
    func description() -> String {
        var description = ""
        for ligne in cartes {
            for carte in ligne {
                if let carte = carte {
                    description += carte.estRetournée ? "\(carte.numero) " : "X "
                } else {
                    description += "[ ] "
                }
            }
            description += "\n"
        }
        return description
    }
}
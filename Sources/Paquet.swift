// Protocole pour le type Paquet
// Définit les propriétés et méthodes nécessaires pour gérer un paquet de cartes.
protocol ProtocolPaquet {
    var cartes: [Carte?] { get set }        // Tableau contenant les cartes du paquet.
    var taillePaquet: Int { get set }       // Taille du paquet (nombre de cartes par rangée et colonne).
    var indexHautDeLaPile: Int { get set } // Index de la carte en haut de la pile.

    mutating func piocher() -> Carte?      // Permet de piocher une carte du paquet.
}

// Structure Paquet
// Implémente le protocole `ProtocolPaquet`, représentant un paquet de cartes mélangées.
struct Paquet: ProtocolPaquet {
    var cartes: [Carte?]                   // Tableau contenant les cartes.
    var taillePaquet: Int                  // Taille du paquet.
    var indexHautDeLaPile: Int             // Index du haut de la pile.

    // Initialisation du paquet en fonction du nombre de joueurs
    // - Paramètre :
    //   - nombreDeJoueur : Nombre de joueurs dans la partie (2, 3 ou 4).
    init(nombreDeJoueur: Int) {
        // Détermine la taille du paquet selon le nombre de joueurs
        switch nombreDeJoueur {
        case 4:
            self.taillePaquet = 10          // Taille de 10x10 pour 4 joueurs
        case 3:
            self.taillePaquet = 8           // Taille de 8x8 pour 3 joueurs
        case 2:
            self.taillePaquet = 6           // Taille de 6x6 pour 2 joueurs
        default:
            self.taillePaquet = 0           // Paquet vide pour un nombre de joueurs invalide
        }

        // Initialise le tableau des cartes avec des cases vides (nil)
        self.cartes = Array(repeating: nil, count: taillePaquet * taillePaquet)
        self.indexHautDeLaPile = 0          // Débute avec l'index au début du paquet

        // Création des cartes dans le paquet
        for i in 1...taillePaquet {         // Itération sur les rangées
            for j in 1...taillePaquet {     // Itération sur les colonnes
                let carte = Carte(numero: i) // Création d'une carte avec un numéro
                // Ajoute la carte au tableau à la position correspondante
                cartes[(i - 1) * taillePaquet + (j - 1)] = carte
            }
        }

        // Mélange aléatoire des cartes dans le paquet
        cartes.shuffle()
    }

    // Fonction pour piocher une carte du paquet
    // - Retour : La carte au sommet de la pile, ou `nil` si le paquet est vide.
    // - Préconditions : Le paquet doit contenir des cartes pour qu'une pioche soit possible.
    mutating func piocher() -> Carte? {
        if indexHautDeLaPile < cartes.count { // Vérifie qu'il reste des cartes à piocher
            let carte = cartes[indexHautDeLaPile] // Récupère la carte au sommet de la pile
            cartes[indexHautDeLaPile] = nil       // Supprime la carte du paquet
            indexHautDeLaPile += 1                // Déplace l'index au sommet de la pile
            return carte
        }
        return nil // Retourne `nil` si le paquet est vide
    }
}

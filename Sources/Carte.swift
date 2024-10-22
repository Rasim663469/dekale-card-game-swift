// Protocole pour la carte
protocol CarteProtocol {
    var numero: Int { get set }
    var estRetournée: Bool { get set }
    
    mutating func retourner() // Méthode pour retourner la carte
}

// Structure pour la carte
struct Carte: CarteProtocol {
    var numero: Int
    var estRetournée: Bool
    
    init(numero: Int) {
        self.numero = numero
        self.estRetournée = false
    }
    
    // Méthode pour retourner la carte
    mutating func retourner() {
        estRetournée.toggle() // Inverse l'état de estRetournée
    }
}

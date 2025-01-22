// Protocole du type Carte
// Ce protocole définit les propriétés et les comportements nécessaires pour une carte.
// Préconditions : 
// - Une carte doit avoir un numéro unique (Int).
// - Une carte doit avoir un état "retournée" (Bool) qui indique si elle est face visible ou non.
protocol ProtocolCarte {
    // Le numéro de la carte
    var numero: Int { get }
    
    // Indique si la carte est retournée ou non
    // true: numero de la carte visible
    // false: numero de la carte non visible
    var estRetournée: Bool { get }

    // Méthode pour retourner la carte (changer son état de retournée à non retournée et vice versa)
    mutating func retourne()
}

// Structure du type Carte
// Cette structure implémente le protocole `ProtocolCarte`.
// Elle représente une carte avec un numéro et un état retourné.
// Préconditions : 
// - Le numéro fourni lors de l'initialisation doit être valide (par exemple, positif ou dans une plage définie).
struct Carte: ProtocolCarte {
    var numero: Int  // Numéro unique de la carte.
    var estRetournée: Bool  // État de la carte, par défaut face visible.

    init(numero: Int){
        self.numero = numero
        self.estRetournée = false
    }

    mutating func retourne(){
        self.estRetournée.toggle()
    }
}
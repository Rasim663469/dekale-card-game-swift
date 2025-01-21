// Protocole du type Carte
// Ce protocole définit les propriétés et les comportements nécessaires pour une carte.
// Préconditions : 
// - Une carte doit avoir un numéro unique (Int).
// - Une carte doit avoir un état "retournée" (Bool) qui indique si elle est face visible ou non.
protocol ProtocolCarte {
    var numero: Int { get set }  // Le numéro de la carte.
    var estRetournée: Bool { get set }  // Indique si la carte est retournée (true) ou face visible (false).

    mutating func retourne()  // Méthode pour changer l'état de la carte (retourner).
}

// Structure du type Carte
// Cette structure implémente le protocole `ProtocolCarte`.
// Elle représente une carte avec un numéro et un état retourné.
// Préconditions : 
// - Le numéro fourni lors de l'initialisation doit être valide (par exemple, positif ou dans une plage définie).
struct Carte: ProtocolCarte {
    var numero: Int  // Numéro unique de la carte.
    var estRetournée: Bool  // État de la carte, par défaut face visible.

    // Initialisateur de la carte
    // - Paramètre :
    //   - numero : Le numéro attribué à la carte.
    // - Préconditions :
    //   - `numero` doit être un entier valide.
    init(numero: Int) {
        self.numero = numero  // Attribution du numéro à la carte.
        estRetournée = true  // Par défaut, la carte est retournée (non visible).
    }

    // Méthode pour retourner la carte
    // Cette méthode change l'état de la carte à "retournée" (true).
    // - Préconditions : La carte doit exister avec des propriétés valides.
    mutating func retourne() {
        self.estRetournée = true  // Définit l'état de la carte comme "retournée".
    }
}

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

struct Carte: ProtocolCarte {
    var numero: Int
    var estRetournée: Bool

    init(numero: Int){
        self.numero = numero
        self.estRetournée = false
    }

    mutating func retourne(){
        self.estRetournée.toggle()
    }
}
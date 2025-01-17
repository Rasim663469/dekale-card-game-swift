protocol ProtocolCarte {
    var numero: Int { get set }
    var estRetournée: Bool { get set }

    mutating func retourne()
}

struct Carte: ProtocolCarte {
    var numero: Int
    var estRetournée: Bool

    init(numero: Int){
        self.numero = numero
        estRetournée = false
    }

    mutating func retourne(){
        self.estRetournée = true
    }
    
}
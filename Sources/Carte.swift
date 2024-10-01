protocol ProtocolCarte {

    var numero: Int { get set }
    var estRetournée: Bool { get set }

}

struct Carte: ProtocolCarte {
    var numero: Int
    var estRetournée: Bool

    init(numero: Int){
        self.numero = numero
        estRetournée = false
    }

    
}
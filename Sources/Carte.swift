//Protocole du type Carte
protocol ProtocolCarte {
    var numero: Int { get set }
    var estRetournée: Bool { get set }

    mutating func retourne()
}

//Structure du type Carte
struct Carte: ProtocolCarte {
    var numero: Int
    var estRetournée: Bool
    
    init(numero: Int){
        self.numero = numero
        estRetournée = true
    }

    //Méthode pour retourner la carte
    mutating func retourne(){
        self.estRetournée = true
    }
    
}
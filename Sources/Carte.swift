import Foundation

protocol CarteProtocol {
    var numero: Int { get set }
    var estRetournee: Bool { get set }
} 

struct Carte: CarteProtocol {
    var numero: Int
    var estRetournee: Bool

    init(numero: Int){
        self.numero = numero
        self.estRetournee = false
    }
}
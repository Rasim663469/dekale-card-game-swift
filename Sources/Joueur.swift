protocol ProtocolJoueur {
    var nom: String { get set }
    var score: Int { get set }
}

struct Joueur: ProtocolJoueur {
    var nom: String

    var score: Int

    init(nom: String){
        self.nom = nom
        self.score = 0 //Initialisation du score
        
    }
}
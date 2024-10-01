import Foundation

func demanderTailleGrille() -> Int {
    var taille: Int?
    
    // Boucle jusqu'à obtenir une entrée valide
    repeat {
        print("Veuillez entrer une taille (entre 3 et 4) : ", terminator: "")
        
        if let input: String = readLine(), let reponse: Int = Int(input) {
            if reponse >= 3 && reponse <= 4 {
                taille = reponse
            } else {
                print("La taille doit être compris entre 2 et 6.")
            }
        } else {
            print("Entrée invalide. Veuillez entrer un nombre entier.")
        }
    } while taille == nil
    
    return taille!
}

func demanderNombreDeJoueurs() -> Int {
    var nombreDeJoueurs: Int?
    
    // Boucle jusqu'à obtenir une entrée valide
    repeat {
        print("Veuillez entrer le nombre de joueurs (entre 2 et 6) : ", terminator: "")
        
        if let input: String = readLine(), let nombre: Int = Int(input) {
            if nombre >= 2 && nombre <= 6 {
                nombreDeJoueurs = nombre
            } else {
                print("Le nombre de joueurs doit être compris entre 2 et 6.")
            }
        } else {
            print("Entrée invalide. Veuillez entrer un nombre entier.")
        }
    } while nombreDeJoueurs == nil
    
    return nombreDeJoueurs!
}

func creerJoueur(nb: Int, tailleGrille: Int) -> [Joueur] {
    var listeJoueur: [Joueur] = []

    for i: Int in 1...nb {
        let nom: String = demanderNomDuJoueur(numero: i)  
        listeJoueur.append(Joueur(nom: nom, tailleGrille: tailleGrille))  
    }

    return listeJoueur
}


func demanderNomDuJoueur(numero : Int) -> String {
    print("Veuillez entrer le nom du joueur numero", numero , ": " ,  terminator: "")
    
    if let nom: String = readLine() {
        return nom
    } else {
        return "Joueur Inconnu"
    }
}

func distribuerCartes(paquet: Paquet, joueurs: [Joueur], tailleGrille: Int) -> [Joueur] {

    var joueursModifiable: [Joueur] = joueurs

    for i: Int in 0..<joueursModifiable.count {
        for j: Int in 0..<tailleGrille {
            for k: Int in 0..<tailleGrille {

                let indiceCarte: Int = i*joueurs.count + j*tailleGrille + k*tailleGrille
                let carte: Carte = paquet.getCarte(n: indiceCarte)

                joueursModifiable[i].ajouterCarte(x: j, y: k, carte: carte)

            }
        }
    }
    
    return joueursModifiable
}

func afficherLesPlateaux(joueurs : [Joueur]){
    for i: Int in 0..<joueurs.count{

        print("plateau de", joueurs[i].nom, ": ")
        joueurs[i].plateau.afficherPlateau()

    }
}
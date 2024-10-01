import Foundation

let nombreDeJoueurs: Int = demanderNombreDeJoueurs()    //Demande le nombre de Joueur
let tailleGrille: Int = demanderTailleGrille()  //Demande la taille de la grille
var listeJoueur: [Joueur] = creerJoueur(nb: nombreDeJoueurs, tailleGrille: tailleGrille)    //Créer les joueurs en demandant leur nom

let taillePaquet: Int = Int(ceil(Double(nombreDeJoueurs) * Double(tailleGrille) * Double(tailleGrille) / 10.0)) //Determine la taille du paquet optimal
let paquet: Paquet = Paquet(taille : taillePaquet ) //Créeation d'un paquet de taille*taille

listeJoueur = distribuerCartes(paquet: paquet, joueurs: listeJoueur, tailleGrille: tailleGrille) //Distribuer carte aux joueurs

for i: Int in 0..<listeJoueur.count{
    listeJoueur[i].plateau.afficherPlateau()
}


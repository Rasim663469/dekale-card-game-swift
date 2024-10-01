import Foundation

let tailleGrille: Int = demanderTailleGrille()  //Demande la taille de la grille
let nombreDeJoueurs: Int = demanderNombreDeJoueurs()    //Demande le nombre de Joueur
var listeJoueur: [Joueur] = creerJoueur(nb: nombreDeJoueurs, tailleGrille: tailleGrille)    //Créer les joueurs en demandant leur nom

let taillePaquet: Int = Int(ceil(Double(nombreDeJoueurs) * Double(tailleGrille) * Double(tailleGrille) / 10.0)) //Determine la taille du paquet optimal
let paquet: Paquet = Paquet(taille : taillePaquet ) //Créeation d'un paquet de taille*taille

listeJoueur = distribuerCartes(paquet: paquet, joueurs: listeJoueur, tailleGrille: tailleGrille) //Distribuer carte aux joueurs


afficherLesPlateaux(joueurs: listeJoueur) //Affiche les plateaux


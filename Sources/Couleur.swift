// ANSI escape codes for terminal text colors
// Ces codes sont utilisés pour modifier la couleur du texte affiché dans un terminal compatible ANSI.

// Code pour réinitialiser la couleur à la valeur par défaut.
let reset = "\u{001B}[0m"

// Dictionnaire contenant les codes de couleur pour différents noms de couleurs.
// Chaque clé est un nom de couleur (String), et la valeur est le code d'échappement ANSI correspondant (String).
let colors: [String: String] = [
    "red": "\u{001B}[31m",       // Rouge
    "green": "\u{001B}[32m",     // Vert
    "yellow": "\u{001B}[33m",    // Jaune
    "blue": "\u{001B}[34m",      // Bleu
    "magenta": "\u{001B}[35m",   // Magenta
    "cyan": "\u{001B}[36m",      // Cyan
    "white": "\u{001B}[37m"      // Blanc
]

/// Affiche un message dans une couleur spécifiée.
/// - Parameters:
///   - message: Le texte à afficher (String).
///   - color: Le nom de la couleur dans laquelle afficher le texte (e.g., `"red"`, `"green"`).
/// - Préconditions:
///   - `color` doit être une clé valide dans le dictionnaire `colors`, ou la couleur par défaut (blanc) sera utilisée.
///   - `message` doit être une chaîne non vide pour que l'affichage ait du sens.
func printColor(_ message: String, color: String) {
    // Récupère le code de la couleur correspondant au nom de couleur fourni.
    // Si le nom de couleur n'existe pas dans le dictionnaire, utilise la couleur blanche par défaut.
    let colorCode = colors[color.lowercased()] ?? colors["white"]!
    
    // Affiche le message dans la couleur choisie, suivi d'une réinitialisation de la couleur.
    print("\(colorCode)\(message)\(reset)")
}

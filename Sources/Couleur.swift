let reset: String = "\u{001B}[0m"        
let colors: [String: String] = [
    "rouge": "\u{001B}[31m",
    "vert": "\u{001B}[32m",
    "jaune": "\u{001B}[33m",
    "bleu": "\u{001B}[34m",
    "violet": "\u{001B}[35m",
    "bleu clair": "\u{001B}[36m",
    "blanc": "\u{001B}[37m"
]

func printColor(_ message: String, color: String) {
    guard colors.keys.contains(color) else {
        fatalError("Couleur invalide")
    }

    let colorCode: String = colors[color.lowercased()] ?? colors["blanc"]!
    print("\(colorCode)\(message)\(reset)")
}
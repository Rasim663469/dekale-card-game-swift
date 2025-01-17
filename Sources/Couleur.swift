// ANSI escape codes for terminal text colors
let reset = "\u{001B}[0m"        // Resets the color
let colors: [String: String] = [
    "red": "\u{001B}[31m",
    "green": "\u{001B}[32m",
    "yellow": "\u{001B}[33m",
    "blue": "\u{001B}[34m",
    "magenta": "\u{001B}[35m",
    "cyan": "\u{001B}[36m",
    "white": "\u{001B}[37m"
]

/// Prints a message in a specified color
/// - Parameters:
///   - message: The text to display
///   - color: The color name (e.g., `"red"`, `"green"`)
func printColor(_ message: String, color: String) {
    // Use the color from the dictionary or default to white if not found
    let colorCode = colors[color.lowercased()] ?? colors["white"]!
    print("\(colorCode)\(message)\(reset)")
}
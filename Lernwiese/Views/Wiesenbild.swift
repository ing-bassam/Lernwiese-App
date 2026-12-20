import SwiftUI

/// Die Reihenfolge entspricht den vier Illustrationsbögen mit je 16 Feldern.
struct Wiesenbild: View {
    let motiv: Picture
    let seite: CGFloat

    static let namen = [
        "Hase", "Möhre", "Affe", "Banane", "Eichhörnchen", "Nuss", "Panda", "Bambus",
        "Biene", "Blüte", "Kuh", "Gras", "Bär", "Honig", "Pinguin", "Fisch",
        "Frosch", "Fliege", "Maus", "Körner", "Igel", "Schnecke", "Raupe", "Blatt",
        "Fuchs", "Hirsch", "Eule", "Wildschwein", "Dachs", "Wal", "Delfin", "Krake",
        "Krabbe", "Hai", "Schwein", "Schaf", "Huhn", "Pferd", "Ziege", "Papagei",
        "Gorilla", "Faultier", "Löwe", "Giraffe", "Zebra", "Nashorn", "Eisbär", "Hund",
        "Katze", "Schmetterling", "Marienkäfer", "Apfel", "Blume", "Küken", "Erdbeere", "Ente",
        "Kastanie", "Wald", "Meer", "Bauernhof", "Dschungel", "Savanne", "Eis und Schnee", "Sonne"
    ]

    var body: some View {
        Group {
            if let nummer = Self.namen.firstIndex(of: motiv.name) {
                Image("Motiv-\(nummer)").resizable().scaledToFit().clipShape(RoundedRectangle(cornerRadius: seite * 0.21))
            } else {
                Text(motiv.emoji).font(.system(size: seite * 0.82))
            }
        }
        .frame(width: seite, height: seite)
        .accessibilityLabel(motiv.name)
    }
}

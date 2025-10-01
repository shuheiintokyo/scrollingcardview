import SwiftUI

struct SimpleBar: Identifiable {
    let id = UUID()
    let name: String
    let englishName: String
    let row: Int
    let column: Int
    let isVisited: Bool
    let icon: String
    
    static let sampleBars: [SimpleBar] = [
        SimpleBar(name: "さくら", englishName: "Sakura", row: 1, column: 1, isVisited: true, icon: "leaf.fill"),
        SimpleBar(name: "つき", englishName: "Moon Bar", row: 1, column: 2, isVisited: false, icon: "moon.stars.fill"),
        SimpleBar(name: "かぜ", englishName: "Wind", row: 1, column: 3, isVisited: false, icon: "wind"),
        SimpleBar(name: "ひかり", englishName: "Light Bar", row: 2, column: 1, isVisited: true, icon: "sun.max.fill"),
        SimpleBar(name: "やま", englishName: "Mountain", row: 2, column: 2, isVisited: false, icon: "mountain.2.fill"),
        SimpleBar(name: "うみ", englishName: "Ocean Bar", row: 2, column: 3, isVisited: false, icon: "water.waves"),
        SimpleBar(name: "ほし", englishName: "Star", row: 3, column: 1, isVisited: true, icon: "star.fill"),
        SimpleBar(name: "ゆめ", englishName: "Dream Bar", row: 3, column: 2, isVisited: false, icon: "cloud.fill"),
        SimpleBar(name: "そら", englishName: "Sky", row: 3, column: 3, isVisited: false, icon: "airplane"),
        SimpleBar(name: "はな", englishName: "Flower Bar", row: 4, column: 1, isVisited: false, icon: "allergens"),
    ]
}

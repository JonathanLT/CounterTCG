//
//  Item.swift
//  CounterTCG
//
//  Created by Jonathan LOQUET on 31/12/2025.
//

//
import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    var cardName: String
    var damageTaken: Int
    var order: Int // <- nouveau champ pour trier

    init(
        cardName: String,
        damageTaken: Int = 0,
        order: Int = 0,
        timestamp: Date = .now
    ) {
        self.cardName = cardName
        self.damageTaken = damageTaken
        self.order = order
        self.timestamp = timestamp
    }
}

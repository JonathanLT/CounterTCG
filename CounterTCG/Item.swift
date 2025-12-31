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
    var step: Int
    var order: Int

    init(
        cardName: String,
        damageTaken: Int = 0,
        step: Int = 1,
        order: Int = 0,
        timestamp: Date = .now
    ) {
        self.cardName = cardName
        self.damageTaken = damageTaken
        self.step = step
        self.order = order
        self.timestamp = timestamp
    }
}

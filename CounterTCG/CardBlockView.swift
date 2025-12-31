//
//  CardBlockView.swift
//  CounterTCG
//
//  Created by Jonathan LOQUET on 31/12/2025.
//

import SwiftUI
import SwiftData
import UIKit


struct CardBlockView: View {
    let item: Item

    // Générateur haptique
    private let haptic = UIImpactFeedbackGenerator(style: .light)

    var body: some View {
        VStack(spacing: 12) {
            Text(item.cardName)
                .font(.headline)
                .multilineTextAlignment(.center)

            Text("\(item.damageTaken)")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(.red)

            Text("damage")
                .font(.caption)
                .foregroundStyle(.secondary)
                .textInputAutocapitalization(TextInputAutocapitalization.characters)

            HStack(spacing: 24) {
                Button {
                    if item.damageTaken - item.step > 0 {
                        item.damageTaken -= item.step
                        haptic.impactOccurred()
                    } else {
                        item.damageTaken = 0
                        haptic.impactOccurred()
                    }
                } label: {
                    Image(systemName: "minus.circle.fill")
                        .font(.title2)
                }

                Text("\(item.step)")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Button {
                    item.damageTaken += item.step
                    haptic.impactOccurred()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 160)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(radius: 4)
        )
        .onAppear {
            // Prépare le moteur haptique pour une meilleure réactivité
            haptic.prepare()
        }
    }
}

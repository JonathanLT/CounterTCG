//
//  EditItemView.swift
//  CounterTCG
//
//  Created by Jonathan LOQUET on 31/12/2025.
//


import SwiftUI
import SwiftData
import UIKit

struct EditItemView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Bindable var item: Item
    @State private var newName: String = ""
    
    // Générateur haptique
    private let haptic = UIImpactFeedbackGenerator(style: .light)

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Nom de la carte")) {
                    TextField("Nom", text: $newName)
                        .textFieldStyle(.roundedBorder)
                }

                Section(header: Text("Dégâts")) {
                    HStack(spacing: 24) {
                        Text("\(item.damageTaken)")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundStyle(.red)
                    }
                    Button("Reset dégâts") {
                        item.damageTaken = 0
                        haptic.impactOccurred()
                    }
                    .foregroundColor(.red)
                }

                Section {
                    Button(role: .destructive) {
                        withAnimation {
                            modelContext.delete(item)
                            dismiss()
                        }
                    } label: {
                        Text("Supprimer la carte")
                            .fontWeight(.bold)
                    }
                }
            }
            .navigationTitle("Éditer carte")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("OK") {
                        item.cardName = newName.isEmpty ? item.cardName : newName
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                newName = item.cardName
                haptic.prepare()
            }
        }
    }
}

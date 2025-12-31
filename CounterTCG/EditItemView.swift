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

    // Valeurs possibles pour le pas
    private let steps = [1, 5, 10, 50]

    // Générateur haptique
    private let haptic = UIImpactFeedbackGenerator(style: .light)

    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Nom
                Section(header: Text("card_name")) {
                    TextField("name", text: $newName)
                        .textFieldStyle(.roundedBorder)
                }

                // MARK: - Dégâts
                Section(header: Text("damage")) {
                    HStack(spacing: 24) {
                        Text("\(item.damageTaken)")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundStyle(.red)
                    }

                    Button("damage_reset") {
                        item.damageTaken = 0
                        haptic.impactOccurred()
                    }
                    .foregroundColor(.red)
                }

                // MARK: - Pas d’incrément
                Section(header: Text("step_size")) {
                    Picker("step", selection: $item.step) {
                        ForEach(steps, id: \.self) { step in
                            Text("\(step)")
                                .tag(step)
                        }
                    }
                    .pickerStyle(.segmented) // ← UNE SEULE LIGNE
                    .onChange(of: item.step) {
                        haptic.impactOccurred()
                    }
                }

                // MARK: - Suppression
                Section {
                    Button(role: .destructive) {
                        withAnimation {
                            modelContext.delete(item)
                            dismiss()
                        }
                    } label: {
                        Text("card_remove")
                            .fontWeight(.bold)
                    }
                }
            }
            .navigationTitle("card_edit")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("ok") {
                        item.cardName = newName.isEmpty ? item.cardName : newName
                        dismiss()
                    }
                }

                ToolbarItem(placement: .cancellationAction) {
                    Button("cancel") {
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

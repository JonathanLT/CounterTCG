//
//  ContentView.swift
//  CounterTCG
//
//  Created by Jonathan LOQUET on 31/12/2025.
//

import SwiftUI
import SwiftData

extension String {
    func localized() -> String {
        let language = AppLanguage.current()

        guard
            let path = Bundle.main.path(forResource: language, ofType: "lproj"),
            let bundle = Bundle(path: path)
        else {
            return NSLocalizedString(self, comment: "")
        }

        return NSLocalizedString(self, bundle: bundle, comment: "")
    }
}

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \Item.order, order: .forward) private var items: [Item]
    
    @State private var selectedItem: Item? = nil
    @State private var isEditing: Bool = false // <- mode édition

    private let columns = [
        GridItem(.adaptive(minimum: 140), spacing: 16)
    ]

    var body: some View {
        var my_lbl: String {
            "hello".localized()
        }
        
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(items) { item in
                        ZStack(alignment: .topTrailing) {
                            CardBlockView(item: item)
                                .onTapGesture {
                                    if !isEditing {
                                        selectedItem = item
                                    }
                                }
                            
                            // Bouton de suppression visible uniquement en mode édition
                            if isEditing {
                                Button {
                                    withAnimation {
                                        modelContext.delete(item)
                                    }
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .buttonSizing(.automatic)
                                        .font(.system(size: 20, weight: .bold, design: .default))
                                        .foregroundColor(.red)
                                        .background(.ultraThinMaterial)
                                        .clipShape(Circle())
                                }
                                .padding(8)
                                .offset(x: -8, y: 8)
                            }
                        }
                    }
                    .onMove(perform: moveItems) // drag & drop
                }
                .padding()
            }
            .navigationTitle(my_lbl)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: addItem) {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(isEditing ? "done" : "edit") {
                        withAnimation {
                            isEditing.toggle()
                        }
                    }
                }
            }
            .sheet(item: $selectedItem) { item in
                EditItemView(item: item)
            }
        }
    }

    private func addItem() {
        withAnimation {
            var card_lbl: String {
                "card_name".localized()
            }
            let maxOrder = items.map(\.order).max() ?? 0
            let card = Item(
                cardName: card_lbl,
                damageTaken: 0,
                step: 1,
                order: maxOrder + 1
            )
            modelContext.insert(card)
        }
    }

    private func moveItems(from source: IndexSet, to destination: Int) {
        var revisedItems = items
        revisedItems.move(fromOffsets: source, toOffset: destination)
        for (index, item) in revisedItems.enumerated() {
            item.order = index
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

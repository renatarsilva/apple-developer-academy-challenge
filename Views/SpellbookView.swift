//
//  SpellbookView.swift
//  apple-developer-academy-challenge
//
//  Created by Renata Silva on 14/11/25.
//

import SwiftUI

struct SpellbookView: View {
    @ObservedObject var vm: MageViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(vm.spellbook) { spell in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(spell.name)
                            .font(.title2.bold())
                        Text(spell.element)
                            .font(.subheadline)
                            .foregroundColor(.purple)
                        Text("Mana Cost: \(spell.manaCost)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(12)
                }
            }
            .padding()
        }
        .navigationTitle("Spellbook")
    }
}

//
//  CastSpellView.swift
//  apple-developer-academy-challenge
//
//  Created by Renata Silva on 14/11/25.
//

import SwiftUI

struct CastSpellView: View {
    @ObservedObject var vm: MageViewModel

    var body: some View {
        ZStack {
            VStack {
                ManaBar(mana: vm.mana)
                    .padding()

                if vm.spellbook.isEmpty {
                    Text("📕 You haven't learned any spells yet.")
                        .foregroundColor(.gray)

                } else {
                    List(vm.spellbook) { spell in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(spell.name).bold()
                                Text(spell.element)
                            }

                            Spacer()
                            Button("Cast") {
                                vm.cast(spell)
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                }

                Spacer()
            }
            .navigationTitle("Cast Spell")

            VStack {
                if vm.showToast, let message = vm.toastMessage {
                    ToastView(message: message)
                        .padding(.top, 50)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
                Spacer()
            }
        }
    }
}

struct ToastView: View {
    let message: String

    var body: some View {
        Text(message)
            .font(.headline)
            .foregroundColor(.white)
            .padding()
            .background(
                Capsule()
                    .fill(Color.purple.gradient)
                    .shadow(radius: 10)
            )
            .padding(.horizontal)
    }
}

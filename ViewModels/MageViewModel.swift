import SwiftUI

class MageViewModel: ObservableObject {
    @Published var mana: Int = 100
    @Published var spellbook: [Spell] = []
    @Published var toastMessage: String?
    @Published var showToast: Bool = false

    let maxMana: Int = 100
    private var manaTimer: Timer?

    let availableSpells = [
        Spell(name:"Fire ball", manaCost: 45, element:"Fire 🔥"),
        Spell(name:"Wind Shield", manaCost: 30, element:"Wind 💨"),
        Spell(name:"Rain of ice", manaCost: 40, element:"Ice ❄️"),
        Spell(name:"Earthquake", manaCost: 50, element:"Earth 🫨 🪨 ") 
    ]

//    init() {
//        startManaRegeneration()
//    }
//
//    private func startManaRegeneration() {
//        manaTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self]  in
//            guard let self = self else { return }
//            if self.mana < self.maxMana {
//                withAnimation {
//                    self.mana = min(self.mana + 5, self.maxMana)
//                }
//            }
//        }
//    }
//
//    deinit {
//        manaTimer?.invalidate()
//    }

    func learn( spell: Spell) {
        if !spellbook.contains(spell) {
            spellbook.append(spell)
            showToastNotification(
                        message: "\(spell.element.split(separator: " ").first ?? "") \(spell.name) learned!")
        }
    }

    func cast(_ spell: Spell) {
        if mana >= spell.manaCost {
            withAnimation {
                mana -= spell.manaCost
            }
            showToastNotification(
                        message: "\(spell.element.split(separator: " ").first ?? "") \(spell.name) cast!")
        } else {
            showToastNotification(
                message: "Não tem mana \(spell.name)")
        }
    }

    private func showToastNotification(message: String) {
        toastMessage = message
        withAnimation {
            showToast = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                self.showToast = false
            }
        }
    }
}

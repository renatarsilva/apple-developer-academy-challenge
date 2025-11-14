import SwiftUI

struct LearnSpellView: View {
    @ObservedObject var vm: MageViewModel

    var body: some View {
        List(vm.availableSpells) { spell in
            HStack {
                VStack(alignment: .leading) {
                    Text(spell.name).bold()
                    Text(spell.element).font(.subheadline)
                }

                Spacer()

                Button("Learn") {
                    vm.learn(spell: spell)
                }
                .buttonStyle(.bordered)
            }
        }
        .navigationTitle("Learn Spells")
    }
}

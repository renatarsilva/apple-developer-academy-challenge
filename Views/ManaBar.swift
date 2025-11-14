import SwiftUI

struct ManaBar: View {
    var mana: Int

    var body: some View {
        VStack(alignment: .leading) {
            Text("Mana: \(mana)")
                .font(.headline)
            ZStack(alignment: .leading) {
                Rectangle()
                    .frame(height: 15)
                    .foregroundColor(.gray.opacity(0.3))
                    .cornerRadius(10)

                Rectangle()
                    .frame(width: CGFloat(mana) * 2, height: 15)
                    .foregroundColor(.blue)
                    .cornerRadius(10)
                    .animation(.easeInOut, value: mana)
            }
        }
    }
}

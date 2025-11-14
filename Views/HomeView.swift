//
//  SwiftUIView.swift
//  apple-developer-academy-challenge
//
//  Created by Renata Silva on 14/11/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject var vm = MageViewModel()
    @State private var showSpellbook: Bool = false
    @State private var showLearnSpell: Bool = false
    @State private var showCastSpell: Bool = false
    
    struct MainButton: ButtonStyle {
            func makeBody(configuration: Configuration) -> some View {
                configuration.label
                    .padding()
                    .font(.title)
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(5)
            }
        }
    var body: some View {
        NavigationStack{
            VStack(spacing: 16){
                Text("Magic Academy").font(.largeTitle.bold())
                    .foregroundColor(.purple)
                MenuCard(icon:"📓", title:"Spellbook", color:.brown){
                    showSpellbook.toggle()
                }
                MenuCard(icon:"📝", title:"Learn Spell", color:.green){
                    showLearnSpell.toggle()
                }
                MenuCard(icon:"🪄", title:"Cast Spell", color:.yellow){
                    showCastSpell.toggle()}
//                .buttonStyle(MainButton())
            }.padding(.horizontal)
            Spacer()
        
        .padding()
        .navigationDestination(isPresented: $showSpellbook){
            SpellbookView(vm:vm)
        }
        .navigationDestination(isPresented: $showLearnSpell){
            LearnSpellView(vm:vm)
        }
        .navigationDestination(isPresented: $showCastSpell){
            CastSpellView(vm:vm)
        }
    }
}
}

struct MenuCard:View{
    let icon : String
    let title : String
    let color : Color
    let action:()->Void
    var body: some View {
        Button(action:action){
            HStack{
                Text(icon).font(.largeTitle)
                Text(title).font(.headline)
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding()
            .background(color.opacity(0.2))
        }
        .foregroundColor(.primary)
    }
}
#Preview {
    HomeView()
}

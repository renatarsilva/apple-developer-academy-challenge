
//
//  Spells.swift
//  apple-developer-academy-challenge
//
//  Created by Renata Silva on 14/11/25.
//

import Foundation

struct Spell: Identifiable, Equatable{
    let id = UUID()
    let name: String
    let manaCost: Int
    let element: String
}
    


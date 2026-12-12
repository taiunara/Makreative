//
//  PBackground.swift
//  Makreativy
//
//  Created by Tainara Nascimento on 08/12/26.
//


//
//  Background.swift
//  Makreative
//
//  Created by Tainara Nascimento on 04/12/26.
//


import SwiftUI

struct Background: View {
    var body: some View {
            Image("bgGreen")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
    }
}

#Preview {
    Background()
}

//
//  CustomTabBar.swift
//  Makreativy
//
//  Created by Tainara Nascimento on 08/12/26.
//


import SwiftUI

struct CustomTabBar: View {

    var body: some View {

        HStack(spacing: 0) {

            // Barra de navegação
            HStack {

                // Início
                Button {
                    print("Início")
                } label: {
                    VStack {
                        Image(systemName: "house.fill")
                        Text("Início")
                    }
                }

                Spacer()

                // Coleções
                Button {
                    print("Coleções")
                } label: {
                    VStack {
                        Image(systemName: "rectangle.stack")
                        Text("Coleções")
                    }
                }

                Spacer()

                // Desafios
                Button {
                    print("Desafios")
                } label: {
                    VStack {
                        Image(systemName: "bolt.fill")
                        Text("Desafios")
                    }
                }

            }
            .padding()
            .background(Color.gray.opacity(0.3))
            .clipShape(Capsule())

            // Botão do dado
            Button {
                print("Sortear maquiagem")
            } label: {
                Image(systemName: "dice.fill")
                    .font(.system(size: 25))
                    .foregroundStyle(.black)
                    .frame(width: 70, height: 70)
                    .background(Color.pink)
                    .clipShape(Circle())
            }
            .padding(.leading, 10)

        }
        .padding(.horizontal, 20)
    }
}

#Preview {
    CustomTabBar()
}

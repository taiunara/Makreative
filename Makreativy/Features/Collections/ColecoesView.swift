//
//  ColecoesView.swift
//  Makreativy
//
//  Created by Tainara Nascimento on 10/12/26.
//


import SwiftUI
import UIKit

struct ColecoesView: View {
    @Binding var combinations: [MakeupCombination]
    var onBack: () -> Void = {}

    @State private var showOnlyFavorites = false
    @State private var itemPendingDelete: MakeupCombination? = nil
    @State private var showDeleteAlert = false

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ZStack {
            Color.blackPink
                .ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Button {
                        onBack()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(Color.white.opacity(0.15))
                            .clipShape(Circle())
                    }

                    Spacer()

                    Text("Coleções")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.white)

                    Spacer()

                    Button {
                        showOnlyFavorites.toggle()
                    } label: {
                        Image(systemName: showOnlyFavorites ? "heart.fill" : "heart")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(Color.white.opacity(0.15))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
                .padding(.bottom, 12)

                let visibleCombinations = showOnlyFavorites ? combinations.filter { $0.isFavorite } : combinations

                if visibleCombinations.isEmpty {
                    Spacer()
                    Text(showOnlyFavorites ? "Nenhuma maquiagem favorita ainda." : "Nenhuma maquiagem salva ainda.")
                        .foregroundStyle(.white)
                    Spacer()
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach($combinations) { $item in
                                if !showOnlyFavorites || item.isFavorite {
                                    NavigationLink {
                                        MakeupDetailView(combination: $item, onDelete: {
                                            if let index = combinations.firstIndex(where: { $0.id == item.id }) {
                                                combinations.remove(at: index)
                                            }
                                        })
                                    } label: {
                                        Group {
                                            if let name = item.drawingImageName,
                                               let uiImage = UIImage(contentsOfFile: documentsPath(for: name).path) {
                                                SavedDrawingManequim(drawingImage: uiImage)
                                            } else {
                                                Manequim(skin: item.skin, eye: item.eye, blush: item.blush, lip: item.lip)
                                            }
                                        }
                                        .padding(8)
                                        .background {
                                            Image("bg")
                                                .resizable()
                                                .scaledToFill()
                                        }
                                        .clipShape(RoundedRectangle(cornerRadius: 25))
                                    }
                                    .buttonStyle(.plain)
                                    .contextMenu {
                                        Button {
                                            if let index = combinations.firstIndex(where: { $0.id == item.id }) {
                                                combinations[index].isFavorite.toggle()
                                            }
                                        } label: {
                                            Label(item.isFavorite ? "Desfavoritar" : "Favoritar",
                                                  systemImage: item.isFavorite ? "heart.slash" : "heart")
                                        }

                                        Button(role: .destructive) {
                                            itemPendingDelete = item
                                            showDeleteAlert = true
                                        } label: {
                                            Label("Excluir", systemImage: "trash")
                                        }
                                    }
                                    .tint(.primary)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
        }
        .alert("Excluir maquiagem?", isPresented: $showDeleteAlert) {
            Button("Excluir", role: .destructive) {
                if let itemPendingDelete,
                   let index = combinations.firstIndex(where: { $0.id == itemPendingDelete.id }) {
                    combinations.remove(at: index)
                }
                itemPendingDelete = nil
            }
            Button("Cancelar", role: .cancel) {
                itemPendingDelete = nil
            }
        } message: {
            Text("Essa ação não pode ser desfeita.")
        }
        .tint(.primary)
    }

    private func documentsPath(for fileName: String) -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }
}

#Preview {
    ColecoesView(combinations: .constant([]))
}

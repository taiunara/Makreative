//
//  MakeupDetailView.swift
//  Makreativy
//
//  Created by Tainara Nascimento on 10/12/26.
//


import SwiftUI
import UIKit

struct MakeupDetailView: View {
    @Binding var combination: MakeupCombination
    var onDelete: () -> Void = {}

    @Environment(\.dismiss) private var dismiss
    @State private var showDeleteAlert = false

    var body: some View {
        ZStack {
            GradientBackgroundTest()

            if let name = combination.drawingImageName,
               let uiImage = UIImage(contentsOfFile: documentsPath(for: name).path) {
                SavedDrawingManequim(drawingImage: uiImage)
            } else {
                Manequim(
                    skin: combination.skin,
                    eye: combination.eye,
                    blush: combination.blush,
                    lip: combination.lip
                )
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    combination.isFavorite.toggle()
                } label: {
                    Image(systemName: combination.isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(combination.isFavorite ? .pink : .white)
                        .frame(width: 40, height: 40)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showDeleteAlert = true
                } label: {
                    Image(systemName: "trash")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 40, height: 40)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }
        }
        .alert("Excluir maquiagem?", isPresented: $showDeleteAlert) {
            Button("Excluir", role: .destructive) {
                onDelete()
                dismiss()
            }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Essa ação não pode ser desfeita.")
        }
    }

    private func documentsPath(for fileName: String) -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }
}

import SwiftUI
import PencilKit

struct DrawView: View {
    @Binding var savedCombinations: [MakeupCombination]
    @Environment(\.dismiss) private var dismiss

    private let makeupManager = MakeupManager()

    @State private var selectedSkin = "Manequim01"
    @State private var showSkinPicker = false
    @State private var canvasView = PKCanvasView()
    @State private var selectedColor: Color = .pink
    @State private var brushWidth: CGFloat = 8
    @State private var isEraser = false
    @State private var selectedTool: DrawingTool = .pen
    @State private var scale: CGFloat = 1.0
    @State private var lastScale: CGFloat = 1.0
    @State private var offset: CGSize = .zero
    @State private var lastOffset: CGSize = .zero
    @State private var isMoveMode = false
    @State private var isMirrored = false

    private let colors: [Color] = [
        .white, .black,
        Color(red: 1.00, green: 0.00, blue: 0.00), // vermelho
        Color(red: 1.00, green: 0.50, blue: 0.00), // laranja
        Color(red: 1.00, green: 1.00, blue: 0.00), // amarelo
        Color(red: 0.20, green: 0.80, blue: 0.20), // verde
        Color(red: 0.00, green: 0.80, blue: 1.00), // ciano
        Color(red: 0.00, green: 0.35, blue: 1.00), // azul
        Color(red: 0.55, green: 0.00, blue: 1.00), // roxo
        Color(red: 1.00, green: 0.20, blue: 0.70)  // magenta
    ]

    var body: some View {
        ZStack {
            Background()

            VStack(spacing: 12) {
                ZStack {
                    Manequim(skin: selectedSkin, eye: nil, blush: nil, lip: nil)
                        .overlay {
                            DrawingCanvasView(canvasView: $canvasView, isUserInteractionEnabled: !isMoveMode, isMirrored: $isMirrored)
                        }
                }
                .scaleEffect(scale)
                .offset(offset)
                .gesture(
                    SimultaneousGesture(
                        MagnificationGesture()
                            .onChanged { value in
                                let newScale = lastScale * value
                                scale = min(max(newScale, 1.0), 4.0)
                            }
                            .onEnded { _ in
                                lastScale = scale
                                withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                    normalizeCanvasPosition()
                                }
                            },
                        DragGesture()
                            .onChanged { value in
                                offset = CGSize(
                                    width: lastOffset.width + value.translation.width,
                                    height: lastOffset.height + value.translation.height
                                )
                            }
                            .onEnded { _ in
                                lastOffset = offset
                                withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                    normalizeCanvasPosition()
                                }
                            }
                    )
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
                .contentShape(Rectangle())

                controls
            }


        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showSkinPicker = true
                } label: {
                    Image(systemName: "paintpalette")
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    canvasView.undoManager?.undo()
                } label: {
                    Image(systemName: "arrow.uturn.backward")
                }
            }
           
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    saveDrawing()
                  } label: {
                    Image(systemName: "checkmark")
                }
            }
        }
        .sheet(isPresented: $showSkinPicker) {
            SkinPickerSheet(selectedSkin: $selectedSkin, options: makeupManager.skinOptions)
        }
        .onChange(of: selectedColor) { _, _ in updateTool() }
        .onChange(of: brushWidth) { _, _ in updateTool() }
        .onChange(of: isEraser) { _, _ in updateTool() }
        .onChange(of: selectedTool) { _, _ in updateTool() }
    }

    private var controls: some View {
        VStack(spacing: 10) {

            HStack {
                Text("Cores")
                    .foregroundStyle(.white)
                    .font(.caption.weight(.semibold))
                Spacer()
                Button {
                    isMirrored.toggle()
                } label: {
                    Label("Espelhar", systemImage: isMirrored ? "circle.lefthalf.filled" : "circle")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(isMirrored ? Color.white.opacity(0.3) : Color.white.opacity(0.2))
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)

                Button {
                    isMoveMode.toggle()
                } label: {
                    Label(isMoveMode ? "Mover" : "Desenhar", systemImage: isMoveMode ? "hand.draw" : "pencil.tip")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.2))
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 12)
            .padding(.top, 12)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    Button {
                        isEraser.toggle()
                        if isEraser { isMoveMode = false }
                    } label: {
                        Image(systemName: "eraser")
                            .foregroundStyle(.white)
                            .frame(width: 32, height: 32)
                            .background(isEraser ? Color.white.opacity(0.25) : Color.clear)
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)

                    ForEach(colors, id: \.self) { color in
                        Circle()
                            .fill(color)
                            .frame(width: 30, height: 30)
                            .overlay(
                                Circle().stroke(Color.white, lineWidth: selectedColor == color ? 3 : 1)
                            )
                            .onTapGesture {
                                selectedColor = color
                                isEraser = false
                                isMoveMode = false
                            }
                    }
                }
                .padding(.horizontal, 12)
            }

            HStack {
                Text("Espessura")
                    .foregroundStyle(.white)
                    .font(.caption)
                Slider(value: $brushWidth, in: 1...20)
            }
            .padding(.horizontal, 12)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    toolButton(title: "Caneta", tool: .pen)
                    toolButton(title: "Marcador", tool: .marker)
                    toolButton(title: "Lápis", tool: .pencil)
                    toolButton(title: "Suave", tool: .soft)
                }
                .padding(.horizontal, 12)
            }

            Spacer(minLength: 0)
        }
        .frame(height: 260)
        .frame(maxWidth: .infinity)
        .background(Color.black.opacity(0.45))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding(.horizontal)
        .padding(.bottom, 4)
    }

    private func toolButton(title: String, tool: DrawingTool) -> some View {
        Button {
            selectedTool = tool
            isEraser = false
            isMoveMode = false
        } label: {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .background(selectedTool == tool && !isEraser ? Color.white.opacity(0.25) : Color.clear)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private func updateTool() {
        if isEraser {
            canvasView.tool = PKEraserTool(.bitmap)
        } else {
            let uiColor = UIColor(selectedColor)
            switch selectedTool {
            case .pen:
                canvasView.tool = PKInkingTool(.pen, color: uiColor, width: brushWidth)
            case .marker:
                canvasView.tool = PKInkingTool(.marker, color: uiColor, width: brushWidth)
            case .pencil:
                canvasView.tool = PKInkingTool(.pencil, color: uiColor, width: brushWidth)
            case .soft:
                let softColor = uiColor.withAlphaComponent(0.08)
                canvasView.tool = PKInkingTool(.marker, color: softColor, width: max(brushWidth * 1.8, 10))
            }
        }
    }

    private func normalizeCanvasPosition() {
        if scale <= 1.0 {
            scale = 1.0
            lastScale = 1.0
            offset = .zero
            lastOffset = .zero
        }
    }

    private func saveDrawing() {
        let bounds = canvasView.bounds
        guard bounds.width > 0, bounds.height > 0 else { return }

        let drawingImage = canvasView.drawing.image(from: bounds, scale: UIScreen.main.scale)

        let exportView = Image(selectedSkin)
            .resizable()
            .scaledToFit()
            .overlay(
                Image(uiImage: drawingImage)
                    .resizable()
                    .scaledToFit()
                    .offset(y: -50)
            )
            .frame(width: 400)

        let renderer = ImageRenderer(content: exportView)
        renderer.scale = 3
        guard let uiImage = renderer.uiImage, let data = uiImage.pngData() else { return }

        let fileName = UUID().uuidString + ".png"
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)

        do {
            try data.write(to: url)
            let item = MakeupCombination(skin: selectedSkin, drawingImageName: fileName)
            savedCombinations.append(item)
            AudioManager.shared.playSave()
            dismiss()
        } catch {
            print("Erro ao salvar desenho: \(error)")
        }
    }
}

enum DrawingTool {
    case pen, marker, pencil, soft
}


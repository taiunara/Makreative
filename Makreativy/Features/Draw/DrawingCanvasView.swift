import SwiftUI
import PencilKit

struct DrawingCanvasView: UIViewRepresentable {
    @Binding var canvasView: PKCanvasView
    var isUserInteractionEnabled: Bool = true
    @Binding var isMirrored: Bool

    func makeCoordinator() -> Coordinator {
        Coordinator(canvasView: $canvasView, isMirrored: $isMirrored)
    }

    func makeUIView(context: Context) -> PKCanvasView {
        canvasView.drawingPolicy = .anyInput
        canvasView.backgroundColor = .clear
        canvasView.isOpaque = false
        canvasView.tool = PKInkingTool(.pen, color: .systemPink, width: 8)
        canvasView.isUserInteractionEnabled = isUserInteractionEnabled
        canvasView.delegate = context.coordinator
        return canvasView
    }

    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        uiView.isUserInteractionEnabled = isUserInteractionEnabled
        context.coordinator.isMirrored = $isMirrored
    }

    final class Coordinator: NSObject, PKCanvasViewDelegate {
        @Binding var canvasView: PKCanvasView
        var isMirrored: Binding<Bool>
        private var isApplyingMirror = false
        private var lastStrokeCount = 0

        init(canvasView: Binding<PKCanvasView>, isMirrored: Binding<Bool>) {
            _canvasView = canvasView
            self.isMirrored = isMirrored
        }

        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            let currentCount = canvasView.drawing.strokes.count

            guard !isApplyingMirror else {
                lastStrokeCount = currentCount
                return
            }

            guard isMirrored.wrappedValue else {
                lastStrokeCount = currentCount
                return
            }

            guard currentCount > lastStrokeCount else {
                lastStrokeCount = currentCount
                return
            }

            let newStrokes = Array(canvasView.drawing.strokes[lastStrokeCount..<currentCount])
            let midX = canvasView.bounds.midX

            let mirroredStrokes = newStrokes.map { stroke -> PKStroke in
                var copy = stroke
                let transform = CGAffineTransform(translationX: midX * 2, y: 0)
                    .scaledBy(x: -1, y: 1)
                copy.transform = copy.transform.concatenating(transform)
                return copy
            }

            isApplyingMirror = true
            var drawing = canvasView.drawing
            drawing.strokes.append(contentsOf: mirroredStrokes)
            canvasView.drawing = drawing
            isApplyingMirror = false
            lastStrokeCount = canvasView.drawing.strokes.count
        }
    }
}

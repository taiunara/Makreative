import SwiftUI

struct GradientBackgroundTest: View {
    @State private var animate = false

    var body: some View {
        AngularGradient(
            gradient: Gradient(stops: [
                .init(color: Color(hex: "B8ACD0"), location: 0.02),
                .init(color: Color(hex: "FEC8D5"), location: 0.50),
                .init(color: Color(hex: "B8ACD0"), location: 0.59),
                .init(color: Color(hex: "F4A5B8"), location: 0.85)
            ]),
            center: animate ? UnitPoint(x: 0.45, y: 0.45) : UnitPoint(x: 0.55, y: 0.55),
            startAngle: .degrees(animate ? -20 : 20),
            endAngle: .degrees(animate ? 340 : 380)
        )
        .blur(radius: 15)
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 5).repeatForever(autoreverses: true)) {
                animate = true
            }
        }
    }
}

private extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1)
    }
}

#Preview {
    GradientBackgroundTest()
}

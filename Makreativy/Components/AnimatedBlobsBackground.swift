import SwiftUI

struct AnimatedBlobsBackground: View {
    var body: some View {
        TimelineView(.animation) { timeline in
            let time = CGFloat(timeline.date.timeIntervalSinceReferenceDate)

            Canvas { context, size in
                context.drawLayer { layer in
                    layer.addFilter(.blur(radius: 35))

                    // Mancha 1 - vinho escuro (fundo)
                    let c1 = CGPoint(
                        x: size.width * (0.30 + 0.10 * sin(time * 0.22)),
                        y: size.height * (0.35 + 0.08 * cos(time * 0.18))
                    )
                    let r1 = min(size.width, size.height) * (0.42 + 0.03 * sin(time * 0.35))
                    let p1 = blobPath(center: c1, baseRadius: r1, phase: time * 0.45)
                    layer.fill(p1, with: .color(Color(red: 0.40, green: 0.05, blue: 0.15)))

                    // Mancha 2 - rosa
                    let c2 = CGPoint(
                        x: size.width * (0.72 + 0.08 * cos(time * 0.20)),
                        y: size.height * (0.30 + 0.10 * sin(time * 0.24))
                    )
                    let r2 = min(size.width, size.height) * (0.30 + 0.03 * cos(time * 0.30))
                    let p2 = blobPath(center: c2, baseRadius: r2, phase: time * 0.55 + 1.2)
                    layer.fill(p2, with: .color(Color(red: 0.88, green: 0.32, blue: 0.55).opacity(0.85)))

                    // Mancha 3 - vinho/rosa médio
                    let c3 = CGPoint(
                        x: size.width * (0.55 + 0.07 * sin(time * 0.16 + 1.0)),
                        y: size.height * (0.72 + 0.08 * cos(time * 0.21 + 0.5))
                    )
                    let r3 = min(size.width, size.height) * (0.34 + 0.025 * sin(time * 0.28))
                    let p3 = blobPath(center: c3, baseRadius: r3, phase: time * 0.40 + 2.4)
                    layer.fill(p3, with: .color(Color(red: 0.65, green: 0.10, blue: 0.28).opacity(0.90)))

                    // Mancha 4 - rosa claro (destaque)
                    let c4 = CGPoint(
                        x: size.width * (0.25 + 0.06 * cos(time * 0.26 + 0.8)),
                        y: size.height * (0.75 + 0.06 * sin(time * 0.19))
                    )
                    let r4 = min(size.width, size.height) * (0.22 + 0.02 * cos(time * 0.32))
                    let p4 = blobPath(center: c4, baseRadius: r4, phase: time * 0.65 + 3.5)
                    layer.fill(p4, with: .color(Color(red: 0.95, green: 0.55, blue: 0.72).opacity(0.75)))

                    // Mancha 5 - vinho profundo
                    let c5 = CGPoint(
                        x: size.width * (0.80 + 0.07 * sin(time * 0.17 + 1.5)),
                        y: size.height * (0.78 + 0.05 * cos(time * 0.23 + 0.7))
                    )
                    let r5 = min(size.width, size.height) * (0.28 + 0.02 * sin(time * 0.27))
                    let p5 = blobPath(center: c5, baseRadius: r5, phase: time * 0.50 + 1.8)
                    layer.fill(p5, with: .color(Color(red: 0.30, green: 0.03, blue: 0.12).opacity(0.85)))

                    // Mancha 6 - pink médio
                    let c6 = CGPoint(
                        x: size.width * (0.45 + 0.09 * cos(time * 0.15 + 2.0)),
                        y: size.height * (0.20 + 0.07 * sin(time * 0.22 + 1.1))
                    )
                    let r6 = min(size.width, size.height) * (0.24 + 0.02 * cos(time * 0.34))
                    let p6 = blobPath(center: c6, baseRadius: r6, phase: time * 0.58 + 2.9)
                    layer.fill(p6, with: .color(Color(red: 0.80, green: 0.20, blue: 0.45).opacity(0.70)))
                }
            }
        }
        .ignoresSafeArea()
        .background(Color(red: 0.12, green: 0.02, blue: 0.06))
    }

    // Gera um caminho fechado e orgânico
    private func blobPath(center: CGPoint, baseRadius: CGFloat, phase: CGFloat) -> Path {
        let pointCount = 8
        var points: [CGPoint] = []

        for i in 0..<pointCount {
            let angle = (CGFloat(i) / CGFloat(pointCount)) * 2 * .pi
            let wave = sin(angle * 3 + phase) * 0.7 + sin(angle * 2 - phase * 0.6) * 0.3
            let radius = baseRadius * (1 + 0.18 * wave)

            let x = center.x + cos(angle) * radius
            let y = center.y + sin(angle) * radius
            points.append(CGPoint(x: x, y: y))
        }

        var path = Path()
        let firstMid = midpoint(points.last!, points.first!)
        path.move(to: firstMid)

        for i in 0..<points.count {
            let current = points[i]
            let next = points[(i + 1) % points.count]
            let mid = midpoint(current, next)
            path.addQuadCurve(to: mid, control: current)
        }

        path.closeSubpath()
        return path
    }

    private func midpoint(_ a: CGPoint, _ b: CGPoint) -> CGPoint {
        CGPoint(x: (a.x + b.x) / 2, y: (a.y + b.y) / 2)
    }
}

#Preview {
    AnimatedBlobsBackground()
}

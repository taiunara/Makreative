import SwiftUI

struct OnboardingStep {
    let title: String
    let text: String
}

struct OnboardingView: View {
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @State private var currentStep = 0

    private let steps: [OnboardingStep] = [
        OnboardingStep(
            title: "Crie sem regras",
            text: "Explore cores, formas e possibilidades. Experimente a maquiagem de um jeito diferente e descubra novas formas de expressar sua criatividade."
        ),
        OnboardingStep(
            title: "Experimente",
            text: "Sorteie combinações inesperadas ou crie sua própria maquiagem desenhando diretamente no manequim."
        ),
        OnboardingStep(
            title: "Guarde suas criações",
            text: "Você também pode desenhar sua própria maquiagem e salvar suas criações na coleção."
        )
    ]

    private let wineColor = Color(red: 0.45, green: 0.08, blue: 0.18)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.90, blue: 0.93),
                    Color(red: 0.96, green: 0.62, blue: 0.72)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            

            VStack(spacing: 7) {
                Spacer()

                Text(steps[currentStep].title)
                    .font(.custom("Halant-SemiBold", size: 34.3))
                    .foregroundStyle(wineColor)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)

                Text(steps[currentStep].text)
                    .font(.custom("Helvetica-light", size: 16))
                    .foregroundStyle(wineColor)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .frame(maxWidth: 340)
                    .padding(.horizontal, 28)
                    .padding(.bottom, 20)

                Button {
                    advance()
                } label: {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(wineColor)
                        .frame(width: 100, height: 56)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.top, 8)

                Spacer()
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, 24)
            .animation(.easeInOut(duration: 0.25), value: currentStep)
        }
    }

    private func advance() {
        if currentStep < steps.count - 1 {
            currentStep += 1
        } else {
            hasSeenOnboarding = true
        }
    }
}

#Preview {
    OnboardingView()
}


import SwiftUI
import UIKit


struct HomeView: View {
        

    private let makeupManager = MakeupManager()

    
    @State private var selectedTab = 0

    @State private var selectedSkin = "Manequim01"
    @State private var selectedEye: String? = nil
    @State private var selectedBlush: String? = nil
    @State private var selectedLip: String? = nil
    @State private var showSkinPicker = false
    
    @State private var canSave = false
    @State private var savedCombinations: [MakeupCombination] = []
    @State private var showSavedFeedback = false
    @State private var isMusicMuted = false

    private let savedKey = "savedCombinations"

    private func loadCombinations() {
        if let data = UserDefaults.standard.data(forKey: savedKey),
           let decoded = try? JSONDecoder().decode([MakeupCombination].self, from: data) {
            savedCombinations = decoded
        }
    }

    private func saveCombinations() { 
        if let data = try? JSONEncoder().encode(savedCombinations) {
            UserDefaults.standard.set(data, forKey: savedKey)
        }
    }
    

    var body: some View {

        NavigationStack {

            TabView(selection: $selectedTab) {

                Tab("Início", systemImage: "house", value: 0) {
                    ZStack {
                        GradientBackgroundTest()
                        Manequim(skin: selectedSkin, eye: selectedEye, blush: selectedBlush, lip: selectedLip)

                        VStack {
                            HStack {
                                Spacer()

                                Button {
                                    showSkinPicker = true
                                } label: {
                                    Image(systemName: "paintpalette")
                                        .font(.system(size: 18, weight: .semibold))
                                        .foregroundStyle(.white)
                                        .frame(width: 20, height: 30)
                                }
                                .buttonStyle(.glass)
                                .background(.pinkDark)
                                .clipShape(Circle())
                                .padding(.trailing, 16)
                                .padding(.top, 30)
                            }
                            Spacer()
                        }
                        

                        if showSavedFeedback {
                            VStack {
                                Text("Maquiagem salva em 'Coleções' ")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background(Color.black.opacity(0.6))
                                    .clipShape(Capsule())
                                    .padding(.top, 100)

                                Spacer()
                            }
                            .transition(.move(edge: .top).combined(with: .opacity))
                        }
                    }
                    .sheet(isPresented: $showSkinPicker) {
                        SkinPickerSheet(selectedSkin: $selectedSkin, options: makeupManager.skinOptions)
                    }
                }

                Tab("Coleções", systemImage: "rectangle.stack", value: 1) {
                    ColecoesView(combinations: $savedCombinations, onBack: {
                        selectedTab = 0
                    })
                }
            

//                Tab("Desafios", systemImage: "bolt", value: 2) {
//                    Text("Desafios")
//                }
            }
            .tint(Color(.cutePink))
            .toolbar {
                if selectedTab == 0 {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            isMusicMuted.toggle()
                            AudioManager.shared.setMusicMuted(isMusicMuted)
                        } label: {
                            Image(systemName: isMusicMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: 40, height: 40)
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }

                    ToolbarItem(placement: .topBarTrailing) {
                        HStack(spacing: 10) {
                       
                            Button {
                                if let selectedEye, let selectedBlush, let selectedLip {
                                    let combination = MakeupCombination(
                                        eye: selectedEye,
                                        blush: selectedBlush,
                                        lip: selectedLip,
                                        skin: selectedSkin
                                    )
                                    savedCombinations.append(combination)
                                    saveCombinations()
                                    canSave = false
                                    AudioManager.shared.playSave()

                                    withAnimation(.easeInOut) {
                                        showSavedFeedback = true
                                    }
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                        withAnimation(.easeInOut) {
                                            showSavedFeedback = false
                                        }
                                    }
                                }
                            } label: {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(.white)
                                    .frame(width: 40, height: 40)
                                    .clipShape(Circle())
                            }
                            .buttonStyle(.plain)
                            .disabled(!canSave)
                            .opacity(canSave ? 1.0 : 0.35)

                            Button {
                                AudioManager.shared.playDice()
                                withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                                    selectedEye = makeupManager.randomEye()
                                    selectedBlush = makeupManager.randomBlush()
                                    selectedLip = makeupManager.randomLip()
                                    canSave = true
                                }
                            } label: {
                                Image(systemName: "dice.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(.white)
                                    .frame(width: 40, height: 40)
                                    .clipShape(Circle())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                   // .sharedBackgroundVisibility(.hidden)
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
            .onAppear {
                loadCombinations()
                AudioManager.shared.playBackground()
            }
            .onChange(of: savedCombinations) { _, _ in
                saveCombinations()
            }
            .onChange(of: selectedTab) { _, newValue in
                if newValue == 0 {
                    AudioManager.shared.playBackground()
                } else {
                    AudioManager.shared.stopBackground()
                }
            }
        }
    }
}

struct SkinPickerSheet: View {
    @Binding var selectedSkin: String
    let options: [String]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Text("Tom de pele")
                .font(.headline)
                .padding(.top, 16)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(options, id: \.self) { option in
                        Button {
                            selectedSkin = option
                            dismiss()
                        } label: {
                            Image(option)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 70, height: 120)
                                .padding(6)
                                .background(selectedSkin == option ? Color.pink.opacity(0.2) : Color.gray.opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(selectedSkin == option ? Color.pink : Color.clear, lineWidth: 2)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }

            Spacer()
        }
        .presentationDetents([.height(260)])
    }
}

#Preview {
    HomeView()
}

import SwiftUI
struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(hex: "667EEA"), Color(hex: "764BA2")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 8) {
                            Text("✨ VibeZodiac")
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text("Discover Your Daily Cosmic Guidance")
                                .font(.system(size: 16))
                                .foregroundColor(.white.opacity(0.9))
                        }
                        .padding(.top, 20)
                        
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                                .scaleEffect(1.5)
                                .padding(40)
                        } else if let error = viewModel.errorMessage {
                            VStack(spacing: 16) {
                                Image(systemName: "exclamationmark.triangle")
                                    .font(.system(size: 48))
                                    .foregroundColor(.white.opacity(0.8))
                                
                                Text(error)
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.center)
                                
                                Button("Try Again") {
                                    Task { await viewModel.loadData() }
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.white.opacity(0.3))
                            }
                            .padding()
                        } else {
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                                ForEach(viewModel.zodiacSigns) { sign in
                                    NavigationLink(destination: HoroscopeDetailView(zodiacSign: sign)) {
                                        ZodiacCardView(sign: sign, hasHoroscope: viewModel.horoscopes[sign.id] != nil)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.bottom, 20)
                }
                .refreshable {
                    await viewModel.refresh()
                }
            }
        }
        .task {
            await viewModel.loadData()
        }
    }
}

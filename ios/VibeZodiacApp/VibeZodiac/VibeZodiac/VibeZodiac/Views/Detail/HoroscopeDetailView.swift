import SwiftUI
struct HoroscopeDetailView: View {
    let zodiacSign: ZodiacSign
    @StateObject private var viewModel: HoroscopeViewModel
    
    init(zodiacSign: ZodiacSign) {
        self.zodiacSign = zodiacSign
        _viewModel = StateObject(wrappedValue: HoroscopeViewModel(zodiacSign: zodiacSign))
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "667EEA"), Color(hex: "764BA2")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    VStack(spacing: 12) {
                        Text(zodiacSign.symbol)
                            .font(.system(size: 80))
                        
                        Text(zodiacSign.name)
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text(zodiacSign.dateRange)
                            .font(.system(size: 16))
                            .foregroundColor(.white.opacity(0.8))
                        
                        if let rating = viewModel.horoscope?.overallRating {
                            HStack(spacing: 4) {
                                ForEach(0..<5) { index in
                                    Image(systemName: index < rating ? "star.fill" : "star")
                                        .foregroundColor(.yellow)
                                }
                            }
                            .padding(.top, 8)
                        }
                    }
                    .padding(.vertical, 30)
                    
                    // Content
                    if viewModel.isLoading {
                        ProgressView()
                            .tint(.white)
                            .scaleEffect(1.5)
                            .padding(60)
                    } else if let error = viewModel.errorMessage {
                        VStack(spacing: 16) {
                            Image(systemName: "exclamationmark.triangle")
                                .font(.system(size: 48))
                                .foregroundColor(.white.opacity(0.8))
                            
                            Text(error)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                            
                            Button("Try Again") {
                                Task { await viewModel.loadHoroscope() }
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.white.opacity(0.3))
                        }
                        .padding()
                    } else if let horoscope = viewModel.horoscope {
                        VStack(spacing: 20) {
                            // Lucky Items
                            HStack(spacing: 20) {
                                LuckyItemView(icon: "number", label: "Lucky Number", value: "\(horoscope.luckyNumber)")
                                LuckyItemView(icon: "paintpalette.fill", label: "Lucky Color", value: horoscope.luckyColor)
                                if let time = horoscope.luckyTime {
                                    LuckyItemView(icon: "clock.fill", label: "Lucky Time", value: time)
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(16)
                            
                            // Horoscope Sections
                            HoroscopeSectionView(
                                icon: "star.fill",
                                title: "Today's Focus",
                                content: horoscope.todaysFocus
                            )
                            
                            HoroscopeSectionView(
                                icon: "heart.fill",
                                title: "Love & Relationships",
                                content: horoscope.loveForecast
                            )
                            
                            HoroscopeSectionView(
                                icon: "briefcase.fill",
                                title: "Career & Work",
                                content: horoscope.careerForecast
                            )
                            
                            HoroscopeSectionView(
                                icon: "dollarsign.circle.fill",
                                title: "Finance",
                                content: horoscope.financeForecast
                            )
                            
                            HoroscopeSectionView(
                                icon: "heart.text.square.fill",
                                title: "Health & Wellness",
                                content: horoscope.healthForecast
                            )
                            
                            // Disclaimer
                            VStack(alignment: .leading, spacing: 8) {
                                Text("⚠️ Disclaimer")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.white.opacity(0.9))
                                
                                Text("For entertainment purposes only. Not intended as professional advice.")
                                    .font(.system(size: 12))
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(12)
                        }
                        .padding()
                    } else {
                        VStack(spacing: 16) {
                            Image(systemName: "moon.stars")
                                .font(.system(size: 48))
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text("No horoscope available for today")
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                            
                            Text("Please check back later")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .padding(40)
                    }
                }
            }
            .refreshable {
                await viewModel.refresh()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadHoroscope()
        }
    }
}
// MARK: - Supporting Views

struct LuckyItemView: View {
    let icon: String
    let label: String
    let value: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.white)
            
            Text(label)
                .font(.system(size: 10))
                .foregroundColor(.white.opacity(0.7))
            
            Text(value)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
    }
}

struct HoroscopeSectionView: View {
    let icon: String
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .foregroundColor(.white)
                
                Text(title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
            }
            
            Text(content)
                .font(.system(size: 15))
                .foregroundColor(.white.opacity(0.9))
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(16)
    }
}

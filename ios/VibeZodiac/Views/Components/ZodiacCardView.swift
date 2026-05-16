import SwiftUI
struct ZodiacCardView: View {
    let sign: ZodiacSign
    let hasHoroscope: Bool
    
    var body: some View {
        VStack(spacing: 12) {
            Text(sign.symbol)
                .font(.system(size: 48))
            
            Text(sign.name)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
            
            Text(sign.dateRange)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.8))
            
            if hasHoroscope {
                Image(systemName: "star.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.yellow)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(
            LinearGradient(
                colors: sign.gradientColors.map { Color(hex: $0) },
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
    }
}

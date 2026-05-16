import Foundation
import Combine    // ADD THIS LINE

@MainActor
class HoroscopeViewModel: ObservableObject {
    @Published var zodiacSign: ZodiacSign
    @Published var horoscope: DailyHoroscope?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let supabase = SupabaseManager.shared
    
    init(zodiacSign: ZodiacSign) {
        self.zodiacSign = zodiacSign
    }
    
    func loadHoroscope() async {
        isLoading = true
        errorMessage = nil
        
        do {
            horoscope = try await supabase.fetchHoroscopeForSign(signId: zodiacSign.id)
        } catch {
            errorMessage = "Failed to load horoscope: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func refresh() async {
        await loadHoroscope()
    }
}

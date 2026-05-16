import Foundation
import Combine  // ADD THIS LINE
@MainActor
class HomeViewModel: ObservableObject {
    @Published var zodiacSigns: [ZodiacSign] = []
    @Published var horoscopes: [UUID: DailyHoroscope] = [:]
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let supabase = SupabaseManager.shared
    
    func loadData() async {
        isLoading = true
        errorMessage = nil
        
        do {
            zodiacSigns = try await supabase.fetchZodiacSigns()
            let todaysHoroscopes = try await supabase.fetchTodaysHoroscopes()
            horoscopes = Dictionary(uniqueKeysWithValues: todaysHoroscopes.map { ($0.zodiacSignId, $0) })
        } catch {
            errorMessage = "Failed to load: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func refresh() async {
        await loadData()
    }
}

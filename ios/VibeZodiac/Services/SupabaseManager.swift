import Foundation
import Supabase

class SupabaseManager {
    static let shared = SupabaseManager()
    
    private(set) var client: SupabaseClient!
    
    private init() {}
    
    func initialize() {
        guard let supabaseURL = URL(string: Configuration.supabaseURL) else {
            fatalError("Invalid Supabase URL")
        }
        
        client = SupabaseClient(
            supabaseURL: supabaseURL,
            supabaseKey: Configuration.supabaseAnonKey
        )
    }
    
    func fetchZodiacSigns() async throws -> [ZodiacSign] {
        let response: [ZodiacSign] = try await client
            .from("zodiac_signs")
            .select()
            .order("sort_order", ascending: true)
            .execute()
            .value
        
        return response
    }
    
    func fetchTodaysHoroscopes() async throws -> [DailyHoroscope] {
        let today = Date().dateOnly
        
        let response: [DailyHoroscope] = try await client
            .from("daily_horoscopes")
            .select()
            .eq("horoscope_date", value: today)
            .execute()
            .value
        
        return response
    }
    
    func fetchHoroscopeForSign(signId: UUID) async throws -> DailyHoroscope? {
        let today = Date().dateOnly
        
        let response: [DailyHoroscope] = try await client
            .from("daily_horoscopes")
            .select()
            .eq("zodiac_sign_id", value: signId.uuidString)
            .eq("horoscope_date", value: today)
            .limit(1)
            .execute()
            .value
        
        return response.first
    }
}

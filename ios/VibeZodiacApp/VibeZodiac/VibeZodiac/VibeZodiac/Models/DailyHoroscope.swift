import Foundation
struct DailyHoroscope: Identifiable, Codable {
    let id: UUID
    let zodiacSignId: UUID
    let horoscopeDate: String
    let todaysFocus: String
    let loveForecast: String
    let careerForecast: String
    let financeForecast: String
    let healthForecast: String
    let luckyNumber: Int
    let luckyColor: String
    let luckyTime: String?
    let metaTitle: String
    let metaDescription: String
    let keywords: [String]?
    let overallRating: Int?
    let createdAt: Date?
    let updatedAt: Date?
    
    enum CodingKeys: String, CodingKey {
        case id
        case zodiacSignId = "zodiac_sign_id"
        case horoscopeDate = "horoscope_date"
        case todaysFocus = "todays_focus"
        case loveForecast = "love_forecast"
        case careerForecast = "career_forecast"
        case financeForecast = "finance_forecast"
        case healthForecast = "health_forecast"
        case luckyNumber = "lucky_number"
        case luckyColor = "lucky_color"
        case luckyTime = "lucky_time"
        case metaTitle = "meta_title"
        case metaDescription = "meta_description"
        case keywords
        case overallRating = "overall_rating"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

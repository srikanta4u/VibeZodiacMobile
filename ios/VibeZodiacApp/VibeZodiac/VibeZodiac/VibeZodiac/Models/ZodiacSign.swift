import Foundation
struct ZodiacSign: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let slug: String
    let symbol: String
    let element: String
    let dateRangeStart: String
    let dateRangeEnd: String
    let sortOrder: Int
    let createdAt: Date?
    
    enum CodingKeys: String, CodingKey {
        case id, name, slug, symbol, element
        case dateRangeStart = "date_range_start"
        case dateRangeEnd = "date_range_end"
        case sortOrder = "sort_order"
        case createdAt = "created_at"
    }
    
    var gradientColors: [String] {
        switch element {
        case "fire": return ["FF416C", "FF4B2B"]
        case "earth": return ["56AB2F", "A8E063"]
        case "air": return ["00C6FF", "0072FF"]
        case "water": return ["5EE7DF", "B490CA"]
        default: return ["667EEA", "764BA2"]
        }
    }
    
    var dateRange: String {
        "\(dateRangeStart) - \(dateRangeEnd)"
    }
}

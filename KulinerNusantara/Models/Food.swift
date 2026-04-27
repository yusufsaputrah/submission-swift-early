import Foundation

struct Food: Codable {
    let id: Int
    let name: String
    let origin: String
    let description: String
    let ingredients: [String]
    let calories: Int
    let images: String
    let category: String
    let difficulty: String
    let servingTime: String
}

struct FoodResponse: Codable {
    let foods: [Food]
}

import Foundation

enum FoodServiceError: LocalizedError {
    case fileNotFound
    case decodingFailed(String)

    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "File data tidak ditemukan. Pastikan foods.json tersedia."
        case .decodingFailed(let detail):
            return "Gagal memuat data: \(detail)"
        }
    }
}

final class FoodService {

    static let shared = FoodService()

    private init() {}

    func loadFoods(completion: @escaping (Result<[Food], FoodServiceError>) -> Void) {
        DispatchQueue.global(qos: .userInitiated).async {
            guard let url = Bundle.main.url(forResource: "foods", withExtension: "json") else {
                DispatchQueue.main.async { completion(.failure(.fileNotFound)) }
                return
            }

            do {
                let data = try Data(contentsOf: url)
                let response = try JSONDecoder().decode(FoodResponse.self, from: data)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    completion(.success(response.foods))
                }
            } catch let error as DecodingError {
                DispatchQueue.main.async {
                    completion(.failure(.decodingFailed(error.localizedDescription)))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(.decodingFailed(error.localizedDescription)))
                }
            }
        }
    }
}

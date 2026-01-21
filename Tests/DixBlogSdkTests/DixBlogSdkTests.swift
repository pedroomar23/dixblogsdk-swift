import XCTest
@testable import DixBlogSdk

final class DixBlogSdkTests : XCTestCase {
    func testArticles() async throws {
        let jsonString = """
            {
              "success": true,
              "data": [
                {
                  "id": "550e8400-e29b-41d4-a716-446655440000",
                  "title": "El Futuro de la Tecnología Blockchain en América Latina",
                  "description": "Análisis profundo sobre cómo la tecnología blockchain está transformando el panorama financiero en América Latina, con casos de uso reales y proyecciones para 2025.",
                  "image": "https://dixblog.dixbase.com/uploads/blockchain-latam.png",
                  "url": "https://dixblog.dixbase.com/article/futuro-blockchain-america-latina",
                  "category": "DixBase",
                  "publishedAt": "2025-10-27T10:30:00.000Z",
                  "slug": "futuro-blockchain-america-latina"
                }
              ],
              "meta": {
                "limit": 10,
                "offset": 0,
                "count": 1
              }
            }
        """
        let jsonData = jsonString.data(using: .utf8)!
        let decoder = JSONDecoder()
        let responseJSON = try decoder.decode(Articles.self, from: jsonData)
        print("✅ DEBUG: JSON RESPONSE \(responseJSON)")
        
        XCTAssertEqual(responseJSON.success, true)
        XCTAssertEqual(responseJSON.data[0].id, "550e8400-e29b-41d4-a716-446655440000")
        XCTAssertEqual(responseJSON.data[0].title, "El Futuro de la Tecnología Blockchain en América Latina")
        XCTAssertEqual(responseJSON.data[0].description, "Análisis profundo sobre cómo la tecnología blockchain está transformando el panorama financiero en América Latina, con casos de uso reales y proyecciones para 2025.")
        XCTAssertEqual(responseJSON.data[0].image, "https://dixblog.dixbase.com/uploads/blockchain-latam.png")
        XCTAssertEqual(responseJSON.data[0].url, "https://dixblog.dixbase.com/article/futuro-blockchain-america-latina")
        XCTAssertEqual(responseJSON.data[0].category, "DixBase")
        XCTAssertEqual(responseJSON.data[0].publishedAt, "2025-10-27T10:30:00.000Z")
        XCTAssertEqual(responseJSON.data[0].slug, "futuro-blockchain-america-latina")
        XCTAssertEqual(responseJSON.meta.limit, 10)
        XCTAssertEqual(responseJSON.meta.offset, 0)
        XCTAssertEqual(responseJSON.meta.count, 1)
    }
}

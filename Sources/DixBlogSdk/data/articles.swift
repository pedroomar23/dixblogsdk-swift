//
//  articles.swift
//  DixBlogSdk
//
//  Created by Pedro Omar  on 1/19/26.
//

import Foundation

public struct Articles : Decodable, Hashable, Encodable, Sendable {
    public let success : Bool
    public let data : [Datas]
    public let meta : Meta
    
    enum CodingKeys : String, CodingKey {
        case success = "success"
        case data = "data"
        case meta = "meta"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.success = try container.decode(Bool.self, forKey: .success)
        self.data = try container.decode([Datas].self, forKey: .data)
        self.meta = try container.decode(Meta.self, forKey: .meta)
    }
    
    public init(success: Bool, data: [Datas], meta: Meta) {
        self.success = success
        self.data = data
        self.meta = meta
    }
}

public struct Datas : Decodable, Hashable, Encodable, Sendable {
    public let id : String
    public let title : String
    public let description : String
    public let image : String
    public let url : String
    public let category : String?
    public let publishedAt : String
    public let slug : String
    
    enum CodingKeys : String, CodingKey {
        case id = "id"
        case title = "title"
        case description = "description"
        case image = "image"
        case url = "url"
        case category = "category"
        case publishedAt = "publishedAt"
        case slug = "slug"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.title = try container.decode(String.self, forKey: .title)
        self.description = try container.decode(String.self, forKey: .description)
        self.image = try container.decode(String.self, forKey: .image)
        self.url = try container.decode(String.self, forKey: .url)
        self.category = try container.decodeIfPresent(String.self, forKey: .category) ?? ""
        self.publishedAt = try container.decode(String.self, forKey: .publishedAt)
        self.slug = try container.decode(String.self, forKey: .slug)
    }
    
    public init(id: String, title: String, description: String, image: String, url: String, category: String?, publishedAt: String, slug: String) {
        self.id = id
        self.title = title
        self.description = description
        self.image = image
        self.url = url
        self.category = category
        self.publishedAt = publishedAt
        self.slug = slug
    }
}

public struct Meta : Decodable, Hashable, Encodable, Sendable {
    public let limit : Int?
    public let offset : Int?
    public let count : Int
    
    enum CodingKeys : String, CodingKey {
        case limit = "limit"
        case offset = "offset"
        case count = "count"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        self.offset = try container.decodeIfPresent(Int.self, forKey: .offset)
        self.count = try container.decode(Int.self, forKey: .count)
    }
    
    public init(limit: Int, offset: Int, count: Int) {
        self.limit = limit
        self.offset = offset
        self.count = count
    }
}


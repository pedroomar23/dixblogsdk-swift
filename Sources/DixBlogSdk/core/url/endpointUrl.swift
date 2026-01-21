//
//  endpointUrl.swift
//  DixBlogSdk
//
//  Created by Pedro Omar  on 1/19/26.
//

import Foundation

public enum EndpointUrl {
    public static let urlString = "https://dixblog.dixbase.com"
    
    case articles
    
    var path : String {
        switch self {
        case .articles: return "/api/public/dixbase-articles"
        }
    }
    
    var url : URL {
        return URL(string: EndpointUrl.urlString + path)!
    }
}

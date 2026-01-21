//
//  api.swift
//  DixBlogSdk
//
//  Created by Pedro Omar  on 1/19/26.
//

import Foundation
import os.log

@available(macOS 11, iOS 15, *)
public class EndpointApi : @unchecked Sendable {
    public static let shared = EndpointApi()
    let logger = Logger()
    let session : URLSession = {
        let delegate = SessionDelegate.shared
        let configuration = URLSessionConfiguration.default
        configuration.httpCookieStorage = HTTPCookieStorage.shared
        configuration.timeoutIntervalForRequest = 10
        return URLSession(configuration: configuration, delegate: delegate, delegateQueue: nil)
    }()
    
    public func articles(limit: Int, offset: Int, completion: @escaping (Result<Articles, NetWorkError>) -> Void) async {
        let decoder = JSONDecoder()
        let requestUrl = EndpointUrl.articles.url
        var request = URLRequest(url: requestUrl)
        request.httpMethod = "GET"
        request.timeoutInterval = 10
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        logger.info("✅ DEBUG: INICIANDO SOLICITUD A GET \(requestUrl.absoluteString)")
        
        do {
            let (data, response) = try await session.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                logger.debug("✅ DEBUG: SERVER RESPONSE \(httpResponse.statusCode)")
                
                if let jsonData = String(data: data, encoding: .utf8) {
                    logger.debug("✅ DEBUG: SERVER RESPONSE \(jsonData)")
                } else {
                    logger.error("❌ DEBUG: SERVER FAILURE RESPONSE")
                }
                
                switch httpResponse.statusCode {
                case 200:
                    let responseJSON = try decoder.decode(Articles.self, from: data)
                    print("✅ DEBUG: JSON RESPONSE \(responseJSON)")
                    completion(.success(responseJSON))
                case 400:
                    print("❌ DEBUG: SERVER FAILURE RESPONSE \(NetWorkError.unknowStatusCode(code: httpResponse.statusCode))")
                default:
                    print("❌ DEBUG: SERVER FAILURE RESPONSE \(NetWorkError.unknowStatusCode(code: httpResponse.statusCode))")
                }
            }
        } catch {
            completion(.failure(NetWorkError.jsonFailure(message: "❌ DEBUG: JSON FAILURE RESPONSE \(error.localizedDescription)")))
            logger.error("❌ DEBUG: JSON FAILURE RESPONSE \(error.localizedDescription)")
        }
    }
}

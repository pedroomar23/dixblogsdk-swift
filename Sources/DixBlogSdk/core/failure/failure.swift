//
//  failure.swift
//  DixBlogSdk
//
//  Created by Pedro Omar  on 1/19/26.
//

import Foundation

public enum NetWorkError : Error {
    case jsonFailure(message: String)
    case unknowStatusCode(code: Int)
}

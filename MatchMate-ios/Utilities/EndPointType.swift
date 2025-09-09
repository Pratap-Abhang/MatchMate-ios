//
//  EndPointType.swift
//  RlightVentes
//
//  Created by Pratap Eknath Abhang on 26/11/23.
//

import Foundation

enum HTTPMethods: String {
    case get = "GET"
    case post = "POST"
}

protocol EndPointType {
    var path: String { get }
    var baseURL: String { get }
    var url: URL? { get }
    var method: HTTPMethods { get }
    var body: Encodable? { get }
    var headers: [String: String]? { get }
    
    var queryParameters: [String: String]? { get }
}

//
//  ProductEndPoint.swift
//  RlightVentes
//
//  Created by Pratap Eknath Abhang on 26/11/23.
//

import Foundation

enum ProductEndPoint {
    case getUserData(results: Int, page: Int, gender: String)
    
}

extension ProductEndPoint: EndPointType {
    var queryParameters: [String: String]? {
        switch self {
        case .getUserData(let results, let page, let gender):
            return [
                "results": "\(results)",
                "page": "\(page)",
                "gender": gender
            ]
        default:
            return nil
        }
    }
    

    var path: String {
        switch self {
            
        case .getUserData: return "api/"
        }
    }

    var baseURL: String {
        return "https://randomuser.me/"
    }

    var url: URL? {
        return URL(string: "\(baseURL)\(path)")
    }

    var method: HTTPMethods {
        switch self{
            case .getUserData: return .get
        }
    }

    var body: Encodable? {
        switch self {
            
        case .getUserData(let results, let page, let gender):
            return GetUserDataRequest(results: results, page: page, gender: gender)
        }
    }

    var headers: [String : String]? {
        APIService.commonHeaders
    }
}

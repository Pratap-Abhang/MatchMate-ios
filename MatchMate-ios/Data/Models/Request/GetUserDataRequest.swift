//
//  GetUserDataRequest.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

struct GetUserDataRequest: Encodable {
    let results: Int
    let page: Int
    let gender: String
}

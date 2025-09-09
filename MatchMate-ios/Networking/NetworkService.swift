//
//  NetworkService.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

class NetworkService {
    
    func getUserData(results: Int, page: Int, gender: String) async throws -> UserResponse {
        return try await APIService.shared.request(
                modelType: UserResponse.self,
                type: ProductEndPoint.getUserData(results: results, page: page, gender: gender)
            )
    }
    
}

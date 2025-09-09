//
//  UserRepository.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

protocol UserRepository {
    func getUserData(results: Int, page: Int, gender: String) async throws -> UserResponse
}

class UserRepositoryImpl: UserRepository {
    
    private let networkService: NetworkService
    
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func getUserData(results: Int, page: Int, gender: String) async throws -> UserResponse {
        return try await networkService.getUserData(results: results, page: page, gender: gender)
    }
    
    
}

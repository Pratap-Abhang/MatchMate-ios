//
//  GetUserDataUseCase.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

class GetUserDataUseCase {
    
    private let userRepository: UserRepository
    
    init(userRepository: UserRepository) {
        self.userRepository = userRepository
    }
    
    func execute(results: Int, page: Int, gender: String) async throws -> UserResponse {
        return try await userRepository.getUserData(results: results, page: page, gender: gender)
    }
}

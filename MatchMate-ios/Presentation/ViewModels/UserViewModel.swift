//
//  UserVewModel.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

import Foundation
import Combine

class UserViewModel: ObservableObject {
    
    @Published var userResponse: [UserData]?
    @Published var errorMessage: String?
    @Published var isLoading = false
    private let getUserDataUseCase: GetUserDataUseCase
    
    init(getUserDataUseCase: GetUserDataUseCase) {
        self.getUserDataUseCase = getUserDataUseCase
    }
    
    func getUserData(results: Int, page: Int, gender: String) async {
//        isLoading = true
        do {
            let response = try await getUserDataUseCase.execute(results: results, page: page, gender: gender)
            self.userResponse = response.results.map{ UserData(user: $0) }
            print("Response --->" , response)
        } catch {
//            self.errorMessage = error.localizedDescription
            print("Error --->" , error)
        }
//        isLoading = false
    }
}

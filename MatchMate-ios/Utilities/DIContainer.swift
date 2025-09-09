//
//  DIContainer.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

final class DIContainer {

    static let shared = DIContainer()

    private init() { }
    
    func makeNetworkService() -> NetworkService {
        return NetworkService()
    }

    func makeUserRepository() -> UserRepository {
        return UserRepositoryImpl(networkService: makeNetworkService())
    }

    func makeGetUserDataUseCase() -> GetUserDataUseCase {
        return GetUserDataUseCase(userRepository: makeUserRepository())
    }

    func makeUserViewModel() -> UserViewModel {
        return UserViewModel(getUserDataUseCase: makeGetUserDataUseCase())
    }
}


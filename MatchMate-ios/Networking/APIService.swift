//
//  NetworkService.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

import Foundation

enum DataError: Error {
    case invalidResponse
    case invalidURL
    case invalidData
    case network(Error?)
    case decoding(Error?)
}

typealias ResultHandler<T> = (Result<T, DataError>) -> Void

final class APIService {

    static let shared = APIService()
    private let networkHandler: NetworkHandler
    private let responseHandler: ResponseHandler

    private init(
        networkHandler: NetworkHandler = NetworkHandler(),
        responseHandler: ResponseHandler = ResponseHandler()
    ) {
        self.networkHandler = networkHandler
        self.responseHandler = responseHandler
    }

    func request<T: Decodable>(
        modelType: T.Type,
        type: EndPointType
    ) async throws -> T {
        guard let url = type.url else {
            throw DataError.invalidURL
        }
        
        guard var urlComponents = URLComponents(string: "\(url)") else {
                throw DataError.invalidURL
            }
        
        if type.method == .get {
            if let queryParams = type.queryParameters {
                    urlComponents.queryItems = queryParams.map { URLQueryItem(name: $0.key, value: $0.value) }
                }
        }
        guard let finalURL = urlComponents.url else {
                throw DataError.invalidURL
            }

        var request = URLRequest(url: finalURL)
        request.httpMethod = type.method.rawValue
        request.allHTTPHeaderFields = type.headers

        if type.method == .post {
            if let parameters = type.body {
                request.httpBody = try JSONEncoder().encode(parameters)
            }
        }

        let data = try await networkHandler.requestDataAPI(urlRequest: request)
        let decodedModel = try responseHandler.parseResponseDecode(data: data, modelType: modelType)

        return decodedModel
    }

    static var commonHeaders: [String: String] {
        return [
            "Content-Type": "application/json"
        ]
    }
}


class NetworkHandler {

    func requestDataAPI(urlRequest: URLRequest) async throws -> Data {
        let (data, response) = try await URLSession.shared.data(for: urlRequest)

                guard let httpResponse = response as? HTTPURLResponse,
                      200 ... 299 ~= httpResponse.statusCode else {
                    throw DataError.invalidResponse
                }
                return data
            }
}

class ResponseHandler {

    func parseResponseDecode<T: Decodable>(
            data: Data,
            modelType: T.Type
        ) throws -> T {
            do {
                let decodedModel = try JSONDecoder().decode(modelType, from: data)
                return decodedModel
            } catch {
                throw DataError.decoding(error)
            }
        }
}

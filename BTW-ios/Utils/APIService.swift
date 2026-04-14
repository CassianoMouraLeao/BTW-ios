//
//  APIService.swift
//  BTW-ios
//
//  Created by Casssiano Leão on 12/03/26.
//

struct APIService {

    static let baseURL = "https://apiURL.com"

    static func getUsersEndpoint() -> String {
        return "\(baseURL)/users"
    }

}

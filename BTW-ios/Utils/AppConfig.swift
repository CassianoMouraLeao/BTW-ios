//
//  AppConfig.swift
//  BTW-ios
//
//  Created by Casssiano Leão on 12/03/26.
//

struct Environment {

    static var isProduction: Bool {
        return true
    }

}

struct AppConfig {

    static var baseURL: String {
        return Environment.isProduction
        ? "https://api.prod.com"
        : "https://api.dev.com"
    }

}

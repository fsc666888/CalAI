
//  NetworkConfig.swift
//  CalAI

import Foundation

enum NetworkEnvironment: String {
    case debug
    case staging
    case production

    var baseURL: String {
        switch self {
        case .debug:      return "http://8.219.168.125:8887"
        case .staging:    return "https://staging-api.caling.com"
        case .production: return "https://api.caling.com"
        }
    }
}

struct NetworkConfig {

    static var environment: NetworkEnvironment = .debug

    static var baseURL: String { environment.baseURL }
    static let apiPrefix = "/api/v1"

    // MARK: - Token & Device

    static var accessToken: String? {
        get { UserDefaults.standard.string(forKey: "cal_access_token") }
        set { UserDefaults.standard.set(newValue, forKey: "cal_access_token") }
    }

    static var refreshToken: String? {
        get { UserDefaults.standard.string(forKey: "cal_refresh_token") }
        set { UserDefaults.standard.set(newValue, forKey: "cal_refresh_token") }
    }

    static var deviceID: String {
        if let id = UserDefaults.standard.string(forKey: "cal_device_id") { return id }
        let id = UUID().uuidString
        UserDefaults.standard.set(id, forKey: "cal_device_id")
        return id
    }

    // MARK: - Headers

    static var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
    }

    /// 需要 JWT 的请求头
    static var baseHeaders: [String: String] {
        var h = commonHeaders
        if let token = accessToken {
            h["Authorization"] = "Bearer \(token)"
        }
        return h
    }

    /// 无需 JWT 的公开请求头
    static var publicHeaders: [String: String] { commonHeaders }

    private static var commonHeaders: [String: String] {
        [
            "Content-Type":    "application/json",
            "Accept-Language": "en-US",
            "X-App-Version":   appVersion,
            "X-Platform":      "ios",
            "X-Timezone":      TimeZone.current.identifier,
            "X-Request-Id":    UUID().uuidString
        ]
    }
}


//  AppService.swift
//  CalAI
//
//  §2.7 健康检查 / §26.9 App 配置下发

import Alamofire

enum AppService {
    case healthCheck            // GET /healthz（无前缀，无需鉴权）
    case getConfig              // GET /api/v1/app/config（无需鉴权）
}

extension AppService: Requestable {

    var url: URLConvertible {
        switch self {
        case .healthCheck: return "\(NetworkConfig.baseURL)/healthz"
        case .getConfig:   return "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)/app/config"
        }
    }

    var method: HTTPMethod { .get }

    var parameters: [String: Any]? { nil }

    var encoding: ParameterEncoding { URLEncoding.default }

    var headers: [String: String] { NetworkConfig.publicHeaders }
}

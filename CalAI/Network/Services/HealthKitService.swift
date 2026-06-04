
//  HealthKitService.swift
//  CalAI
//
//  §15 Apple Health 同步

import Alamofire

enum HealthKitService {
    case getStatus              // GET  /healthkit/status      §15.1
    case authorize([String: Any])// POST /healthkit/authorize  §15.2
    case sync([String: Any])    // POST /healthkit/sync        §15.3
}

extension HealthKitService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .getStatus:   return "\(base)/healthkit/status"
        case .authorize:   return "\(base)/healthkit/authorize"
        case .sync:        return "\(base)/healthkit/sync"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getStatus: return .get
        default:         return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .authorize(p), let .sync(p): return p
        case .getStatus:                      return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

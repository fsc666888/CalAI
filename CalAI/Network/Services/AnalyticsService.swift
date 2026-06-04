
//  AnalyticsService.swift
//  CalAI
//
//  §18 埋点与通知

import Alamofire

enum AnalyticsService {
    case reportEvents([String: Any])        // POST /analytics/events          §18.1
    case bindDevice([String: Any])          // POST /notifications/devices     §18.2
    case updatePreferences([String: Any])   // PUT  /notifications/preferences §18.3
}

extension AnalyticsService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .reportEvents:       return "\(base)/analytics/events"
        case .bindDevice:         return "\(base)/notifications/devices"
        case .updatePreferences:  return "\(base)/notifications/preferences"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .updatePreferences: return .put
        default:                 return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .reportEvents(p),
             let .bindDevice(p),
             let .updatePreferences(p):
            return p
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

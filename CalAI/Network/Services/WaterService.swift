
//  WaterService.swift
//  CalAI
//
//  §10 喝水记录

import Alamofire

enum WaterService {
    case getWater(date: String)         // GET    /water                 §10.1
    case addLog([String: Any])          // POST   /water/logs            §10.2
    case deleteLog(id: Int)             // DELETE /water/logs/{id}       §10.3
    case updatePresets([String: Any])   // PUT    /water/presets         §10.4
}

extension WaterService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case let .getWater(date):  return "\(base)/water?date=\(date)"
        case .addLog:              return "\(base)/water/logs"
        case let .deleteLog(id):   return "\(base)/water/logs/\(id)"
        case .updatePresets:       return "\(base)/water/presets"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getWater:       return .get
        case .addLog:         return .post
        case .deleteLog:      return .delete
        case .updatePresets:  return .put
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .addLog(p), let .updatePresets(p): return p
        default:                                     return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

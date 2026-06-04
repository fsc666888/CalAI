
//  ExerciseService.swift
//  CalAI
//
//  §11 运动记录

import Alamofire

enum ExerciseService {
    case getMeta                        // GET    /exercises/meta          §11.0
    case logPreset([String: Any])       // POST   /exercises/logs          §11.1
    case logManual([String: Any])       // POST   /exercises/manual        §11.3
    case deleteLog(id: Int)             // DELETE /exercises/logs/{id}     §11.4
}

extension ExerciseService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .getMeta:            return "\(base)/exercises/meta"
        case .logPreset:          return "\(base)/exercises/logs"
        case .logManual:          return "\(base)/exercises/manual"
        case let .deleteLog(id):  return "\(base)/exercises/logs/\(id)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getMeta:     return .get
        case .deleteLog:   return .delete
        default:           return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .logPreset(p), let .logManual(p): return p
        default:                                    return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}


//  NLPService.swift
//  CalAI
//
//  §7 自然语言食物记录 / §11.2 自然语言运动 / §26.2 最近输入

import Alamofire

enum NLPService {
    // 食物 NLP
    case parseMeal([String: Any])           // POST /meal/nlp/parse       §7.1
    case confirmMeal([String: Any])         // POST /meal/nlp/confirm     §7.2
    // 运动 NLP
    case parseExercise([String: Any])       // POST /exercises/nlp/parse  §11.2
    case confirmExercise([String: Any])     // POST /exercises/nlp/confirm §11.2
    // 最近输入（type: "meal" | "exercise"）
    case getRecent(type: String)            // GET  /nlp/recent           §26.2.1
    case deleteRecent(id: Int, type: String)// DELETE /nlp/recent/{id}   §26.2.2
}

extension NLPService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .parseMeal:                      return "\(base)/meal/nlp/parse"
        case .confirmMeal:                    return "\(base)/meal/nlp/confirm"
        case .parseExercise:                  return "\(base)/exercises/nlp/parse"
        case .confirmExercise:                return "\(base)/exercises/nlp/confirm"
        case let .getRecent(type):            return "\(base)/nlp/recent?type=\(type)"
        case let .deleteRecent(id, type):     return "\(base)/nlp/recent/\(id)?type=\(type)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getRecent:    return .get
        case .deleteRecent: return .delete
        default:            return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .parseMeal(p),
             let .confirmMeal(p),
             let .parseExercise(p),
             let .confirmExercise(p):
            return p
        case .getRecent, .deleteRecent:
            return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

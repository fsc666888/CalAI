
//  ProgressService.swift
//  CalAI
//
//  §13 进度页（周维度）

import Alamofire

enum ProgressService {
    case getWeekly(weekStart: String?)
}

extension ProgressService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case let .getWeekly(weekStart):
            if let ws = weekStart { return "\(base)/progress/weekly?week_start=\(ws)" }
            return "\(base)/progress/weekly"
        }
    }

    var method: HTTPMethod { .get }

    var parameters: [String: Any]? { nil }

    var encoding: ParameterEncoding { URLEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

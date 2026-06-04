
//  FoodDBService.swift
//  CalAI
//
//  §9 第三方食物数据库

import Alamofire
import Foundation

enum FoodDBService {
    case search(query: String, page: Int, pageSize: Int)    // GET  /food-db/search               §9.1
    case recentSearches                                      // GET  /food-db/recent               §9.2
    case getItem(id: Int)                                    // GET  /food-db/items/{item_id}      §9.3
    case attachItem(id: Int, [String: Any])                  // POST /food-db/items/{item_id}/attach §9.4
}

extension FoodDBService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case let .search(q, page, size):
            let encoded = q.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? q
            return "\(base)/food-db/search?q=\(encoded)&page=\(page)&page_size=\(size)"
        case .recentSearches:
            return "\(base)/food-db/recent"
        case let .getItem(id):
            return "\(base)/food-db/items/\(id)"
        case let .attachItem(id, _):
            return "\(base)/food-db/items/\(id)/attach"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .attachItem: return .post
        default:          return .get
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .attachItem(_, p): return p
        default:                    return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

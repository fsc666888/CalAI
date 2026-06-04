
//  SubscriptionService.swift
//  CalAI
//
//  §17 订阅与支付 / §17.7 付费墙 / §26.5 家庭会员

import Alamofire

enum SubscriptionService {
    // 订阅
    case getStatus                          // GET  /subscriptions/status        §17.1
    case getProducts                        // GET  /subscriptions/products       §17.2（无需 JWT）
    case verify([String: Any])              // POST /subscriptions/verify         §17.3
    case restore                            // POST /subscriptions/restore        §17.4
    case upgrade([String: Any])             // POST /subscriptions/upgrade        §17.5
    case syncStatus                         // POST /subscriptions/sync-status    §17.6
    // 付费墙检查（scene: scan|progress|post_login|settings_subscription）
    case checkPaywall(scene: String)        // GET  /paywall/check               §17.7
    // 家庭会员（P1 预留）
    case createFamilyPlan([String: Any])    // POST /family-plans/create         §26.5
    case joinFamilyPlan([String: Any])      // POST /family-plans/join           §26.5
    case getFamilyPlan                      // GET  /family-plans/me             §26.5
    case removeFamilyMember(uid: Int)       // DELETE /family-plans/members/{uid}§26.5
}

extension SubscriptionService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .getStatus:                   return "\(base)/subscriptions/status"
        case .getProducts:                 return "\(base)/subscriptions/products"
        case .verify:                      return "\(base)/subscriptions/verify"
        case .restore:                     return "\(base)/subscriptions/restore"
        case .upgrade:                     return "\(base)/subscriptions/upgrade"
        case .syncStatus:                  return "\(base)/subscriptions/sync-status"
        case let .checkPaywall(scene):     return "\(base)/paywall/check?scene=\(scene)"
        case .createFamilyPlan:            return "\(base)/family-plans/create"
        case .joinFamilyPlan:              return "\(base)/family-plans/join"
        case .getFamilyPlan:               return "\(base)/family-plans/me"
        case let .removeFamilyMember(uid): return "\(base)/family-plans/members/\(uid)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getStatus, .getProducts, .checkPaywall, .getFamilyPlan: return .get
        case .removeFamilyMember:                                      return .delete
        default:                                                       return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .verify(p),
             let .upgrade(p),
             let .createFamilyPlan(p),
             let .joinFamilyPlan(p):
            return p
        default:
            return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] {
        switch self {
        case .getProducts:
            return NetworkConfig.publicHeaders  // 购买页 SKU 无需鉴权
        default:
            return NetworkConfig.baseHeaders
        }
    }
}

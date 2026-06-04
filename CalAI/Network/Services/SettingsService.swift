
//  SettingsService.swift
//  CalAI
//
//  §16 设置与系统配置（含反馈、邀请码、小组件、评分、分享）

import Alamofire

enum SettingsService {
    // 设置
    case getSettings                        // GET  /settings                §16.1
    case updateSettings([String: Any])      // PUT  /settings                §16.2
    // 反馈
    case submitFeedback([String: Any])      // POST /feedback                §16.3
    // 邀请码
    case redeemInvitation([String: Any])    // POST /invitations/redeem      §16.4
    // 小组件配置
    case getWidgetConfig                    // GET  /widgets/config          §16.5
    case updateWidgetConfig([String: Any])  // PUT  /widgets/config          §16.5
    // 好评引导
    case getRatingPrompt(scene: String)     // GET  /rating/prompt           §16.6
    case dismissRating                      // POST /rating/dismiss          §16.6
    // 分享卡片
    case generateShareCard([String: Any])   // POST /share/daily-card        §26.3
}

extension SettingsService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .getSettings:                    return "\(base)/settings"
        case .updateSettings:                 return "\(base)/settings"
        case .submitFeedback:                 return "\(base)/feedback"
        case .redeemInvitation:               return "\(base)/invitations/redeem"
        case .getWidgetConfig:                return "\(base)/widgets/config"
        case .updateWidgetConfig:             return "\(base)/widgets/config"
        case let .getRatingPrompt(scene):     return "\(base)/rating/prompt?scene=\(scene)"
        case .dismissRating:                  return "\(base)/rating/dismiss"
        case .generateShareCard:              return "\(base)/share/daily-card"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getSettings, .getWidgetConfig, .getRatingPrompt: return .get
        case .updateSettings, .updateWidgetConfig:             return .put
        default:                                               return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .updateSettings(p),
             let .submitFeedback(p),
             let .redeemInvitation(p),
             let .updateWidgetConfig(p),
             let .generateShareCard(p):
            return p
        default:
            return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

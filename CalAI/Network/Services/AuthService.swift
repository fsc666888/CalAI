
//  AuthService.swift
//  CalAI
//
//  §3 鉴权与会话

import Alamofire

enum AuthService {
    case oauthLogin([String: Any])          // POST /auth/oauth/login      §3.1 Google/Apple 登录
    case emailLogin([String: Any])          // POST /auth/email/login      §3.2 邮箱快捷登录（联调）
    case sendEmailCode([String: Any])       // POST /auth/email/send-code  §3.3 发送验证码
    case emailCodeLogin([String: Any])      // POST /auth/email/code-login §3.4 验证码登录
    case refreshToken([String: Any])        // POST /auth/token/refresh    §3.5 刷新令牌
    case logout([String: Any])              // POST /auth/logout           §3.6 登出（需 JWT）
    case me                                 // GET  /auth/me               §3.7 获取当前用户
    case deleteAccount                      // DELETE /account             §3.8 注销账号
}

extension AuthService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .oauthLogin:      return "\(base)/auth/oauth/login"
        case .emailLogin:      return "\(base)/auth/email/login"
        case .sendEmailCode:   return "\(base)/auth/email/send-code"
        case .emailCodeLogin:  return "\(base)/auth/email/code-login"
        case .refreshToken:    return "\(base)/auth/token/refresh"
        case .logout:          return "\(base)/auth/logout"
        case .me:              return "\(base)/auth/me"
        case .deleteAccount:   return "\(base)/account"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .me:            return .get
        case .deleteAccount: return .delete
        default:             return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .oauthLogin(p),
             let .emailLogin(p),
             let .sendEmailCode(p),
             let .emailCodeLogin(p),
             let .refreshToken(p),
             let .logout(p):
            return p
        case .me, .deleteAccount:
            return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] {
        // 登录/注册/刷新 不需要携带 token
        switch self {
        case .oauthLogin, .emailLogin, .sendEmailCode, .emailCodeLogin, .refreshToken:
            return NetworkConfig.publicHeaders
        default:
            return NetworkConfig.baseHeaders
        }
    }
}

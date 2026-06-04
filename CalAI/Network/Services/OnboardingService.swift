
//  OnboardingService.swift
//  CalAI
//
//  §4 用户引导、个人资料与营养目标

import Alamofire

enum OnboardingService {
    // Onboarding
    case saveStep([String: Any])                            // PUT  /onboarding/step     §4.1
    case complete([String: Any])                            // POST /onboarding/complete  §4.2
    // Profile
    case getProfile                                         // GET  /profile             §4.3
    case updateProfile([String: Any], recalculate: Bool)    // PUT  /profile             §4.4
    // Targets
    case getTargets(recalculate: Bool)                      // GET  /targets             §4.5
    case updateTargets([String: Any])                       // PUT  /targets             §4.6
}

extension OnboardingService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .saveStep:                           return "\(base)/onboarding/step"
        case .complete:                           return "\(base)/onboarding/complete"
        case .getProfile:                         return "\(base)/profile"
        case let .updateProfile(_, recalculate):  return recalculate ? "\(base)/profile?recalculate_targets=true" : "\(base)/profile"
        case let .getTargets(recalculate):        return recalculate ? "\(base)/targets?recalculate=true" : "\(base)/targets"
        case .updateTargets:                      return "\(base)/targets"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .saveStep, .updateProfile, .updateTargets: return .put
        case .complete:                                  return .post
        case .getProfile, .getTargets:                  return .get
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .saveStep(p),
             let .complete(p),
             let .updateProfile(p, _),
             let .updateTargets(p):
            return p
        case .getProfile, .getTargets:
            return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}


//  FoodService.swift
//  CalAI
//
//  §8 食物记录与详情

import Alamofire

enum FoodService {
    case createFood([String: Any])                                      // POST   /foods                                   §8.1
    case getFood(id: Int)                                               // GET    /foods/{food_id}                         §8.2
    case updateFood(id: Int, [String: Any])                             // PUT    /foods/{food_id}                         §8.3
    case deleteFood(id: Int)                                            // DELETE /foods/{food_id}                         §8.4
    case getIngredients(foodId: Int)                                    // GET    /foods/{food_id}/ingredients             §8.5
    case addIngredient(foodId: Int, [String: Any])                      // POST   /foods/{food_id}/ingredients             §8.6
    case updateIngredient(foodId: Int, ingredientId: Int, [String: Any])// PUT    /foods/{food_id}/ingredients/{id}        §8.7
    case deleteIngredient(foodId: Int, ingredientId: Int)               // DELETE /foods/{food_id}/ingredients/{id}        §8.8
    case getAIAdvice(foodId: Int)                                       // POST   /foods/{food_id}/ai-advice              §8.9
}

extension FoodService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .createFood:
            return "\(base)/foods"
        case let .getFood(id), let .updateFood(id, _), let .deleteFood(id):
            return "\(base)/foods/\(id)"
        case let .getIngredients(fid), let .addIngredient(fid, _):
            return "\(base)/foods/\(fid)/ingredients"
        case let .updateIngredient(fid, iid, _), let .deleteIngredient(fid, iid):
            return "\(base)/foods/\(fid)/ingredients/\(iid)"
        case let .getAIAdvice(fid):
            return "\(base)/foods/\(fid)/ai-advice"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .createFood, .addIngredient, .getAIAdvice: return .post
        case .updateFood, .updateIngredient:             return .put
        case .deleteFood, .deleteIngredient:             return .delete
        case .getFood, .getIngredients:                  return .get
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .createFood(p),
             let .updateFood(_, p),
             let .addIngredient(_, p),
             let .updateIngredient(_, _, p):
            return p
        default:
            return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

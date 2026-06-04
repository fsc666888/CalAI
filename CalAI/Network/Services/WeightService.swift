
//  WeightService.swift
//  CalAI
//
//  §13A 体重详情页 / §14 体重照片

import Foundation
import Alamofire

enum WeightService {
    // 体重聚合首屏
    case getWeights(range: String?)             // GET    /weights                      §13A.1
    // 体重记录
    case getLogs(page: Int, pageSize: Int)      // GET    /weights/logs                 §13A.2
    case addLog([String: Any])                  // POST   /weights/logs                 §13A.2
    case deleteLog(id: Int)                     // DELETE /weights/logs/{id}            §13A.2
    // 目标体重
    case updateTarget([String: Any])            // PUT    /weights/target               §13A.3
    // 趋势 & AI 预测
    case getTrend(range: String)                // GET    /weights/trend                §13A.4
    case getAIForecast                          // GET    /weights/ai-forecast          §13A.4
    // 进度照片
    case uploadPhoto                            // POST   /weights/photos (multipart)   §14.1
    case getPhoto(id: Int)                      // GET    /weights/photos/{photo_id}    §14.2
    case getPhotos(page: Int, pageSize: Int)    // GET    /weights/photos               §14.2
    case deletePhoto(id: Int)                   // DELETE /weights/photos/{photo_id}    §14.3
}

extension WeightService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case let .getWeights(range):
            if let r = range { return "\(base)/weights?range=\(r)" }
            return "\(base)/weights"
        case let .getLogs(page, size):
            return "\(base)/weights/logs?page=\(page)&page_size=\(size)"
        case .addLog:
            return "\(base)/weights/logs"
        case let .deleteLog(id):
            return "\(base)/weights/logs/\(id)"
        case .updateTarget:
            return "\(base)/weights/target"
        case let .getTrend(range):
            return "\(base)/weights/trend?range=\(range)"
        case .getAIForecast:
            return "\(base)/weights/ai-forecast"
        case .uploadPhoto, .getPhotos:
            return "\(base)/weights/photos"
        case let .getPhoto(id), let .deletePhoto(id):
            return "\(base)/weights/photos/\(id)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .addLog, .uploadPhoto:                 return .post
        case .updateTarget:                         return .put
        case .deleteLog, .deletePhoto:              return .delete
        case .getWeights, .getLogs, .getTrend,
             .getAIForecast, .getPhoto, .getPhotos: return .get
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .addLog(p), let .updateTarget(p): return p
        default:                                    return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

// MARK: - 照片上传入参
struct WeightPhotoUploadParams {
    let imageData: Data
    let weightKg: Double
    let takenDate: String?      // YYYY-MM-DD，可选，默认今天

    func build(into form: MultipartFormData) {
        form.append(imageData, withName: "image_file", fileName: "weight.jpg", mimeType: "image/jpeg")
        form.append(Data("\(weightKg)".utf8), withName: "weight_kg")
        if let date = takenDate { form.append(Data(date.utf8), withName: "taken_date") }
    }
}

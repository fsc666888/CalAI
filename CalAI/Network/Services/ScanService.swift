
//  ScanService.swift
//  CalAI
//
//  §6 AI 扫描与条码

import Alamofire
import Foundation

enum ScanService {
    case createTask                                     // POST /scan/tasks                      §6.1（multipart）
    case getTaskStatus(taskId: String)                  // GET  /scan/tasks/{task_id}            §6.2
    case confirmTask(taskId: String, [String: Any])     // POST /scan/tasks/{task_id}/confirm    §6.3
    case barcodeLookup(code: String)                    // GET  /barcode/lookup                  §6.5
}

extension ScanService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case .createTask:
            return "\(base)/scan/tasks"
        case let .getTaskStatus(taskId):
            return "\(base)/scan/tasks/\(taskId)"
        case let .confirmTask(taskId, _):
            return "\(base)/scan/tasks/\(taskId)/confirm"
        case let .barcodeLookup(code):
            return "\(base)/barcode/lookup?code=\(code)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getTaskStatus, .barcodeLookup: return .get
        default:                             return .post
        }
    }

    var parameters: [String: Any]? {
        switch self {
        case let .confirmTask(_, p): return p
        default:                     return nil
        }
    }

    var encoding: ParameterEncoding { JSONEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

// MARK: - 图片上传入参
struct ScanUploadParams {
    let imageData: Data
    let mealType: String?       // breakfast|lunch|dinner|snack
    let portion: Double?        // 0.1~100，默认 1
    let detailText: String?     // ≤200 字符
    let crop: [String: Any]?

    /// 构建 MultipartFormData
    func build(into form: MultipartFormData) {
        form.append(imageData, withName: "image_file", fileName: "scan.jpg", mimeType: "image/jpeg")
        if let mealType { form.append(Data(mealType.utf8), withName: "meal_type") }
        if let portion  { form.append(Data("\(portion)".utf8), withName: "portion") }
        if let detail   = detailText { form.append(Data(detail.utf8), withName: "detail_text") }
        if let cropJSON = try? JSONSerialization.data(withJSONObject: crop as Any) {
            form.append(cropJSON, withName: "crop")
        }
    }
}

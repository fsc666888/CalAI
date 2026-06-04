
//  Requestable.swift
//  CalAI

import Foundation
import Alamofire

protocol Requestable {
    var url: URLConvertible { get }
    var method: HTTPMethod { get }
    var parameters: [String: Any]? { get }
    var encoding: ParameterEncoding { get }
    var headers: [String: String] { get }
}

extension Requestable {

    /// 普通 JSON 请求
    func sendRequest(requestModifier: Session.RequestModifier? = nil) -> DataRequest {
        AF.request(
            url,
            method: method,
            parameters: parameters,
            encoding: encoding,
            headers: HTTPHeaders(headers),
            requestModifier: requestModifier
        )
    }

    /// multipart/form-data 上传（用于图片类接口）
    func uploadRequest(multipartFormData: @escaping (MultipartFormData) -> Void) -> UploadRequest {
        AF.upload(
            multipartFormData: multipartFormData,
            to: url,
            method: method,
            headers: HTTPHeaders(headers)
        )
    }
}

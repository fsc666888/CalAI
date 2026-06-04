
//  APIResponse.swift
//  CalAI

import Foundation

/// 通用响应包装
struct APIResponse<T: Decodable>: Decodable {
    let code: Int
    let message: String
    let data: T?
    let requestId: String?
    let serverTime: String?

    enum CodingKeys: String, CodingKey {
        case code, message, data
        case requestId  = "request_id"
        case serverTime = "server_time"
    }

    var isSuccess: Bool { code == 0 }
}

/// 分页列表响应
struct PageData<T: Decodable>: Decodable {
    let list: [T]
    let total: Int
    let page: Int
    let pageSize: Int
    let hasMore: Bool

    enum CodingKeys: String, CodingKey {
        case list, total, page
        case pageSize = "page_size"
        case hasMore  = "has_more"
    }
}

/// 无业务数据的响应占位
struct EmptyData: Decodable {}

// MARK: - Business Error Codes

enum APIErrorCode: Int {
    case success            = 0
    case badRequest         = 4001001
    case unauthorized       = 4011001
    case loginExpired       = 4011002
    case tokenRevoked       = 4011003
    case invalidRefresh     = 4011004
    case refreshExpired     = 4011005
    case deviceMismatch     = 4011006
    case invalidOAuth       = 4011007
    case forbidden          = 4031001
    case notFound           = 4041001
    case duplicate          = 4091001
    case validationFailed   = 4221001
    case tooManyRequests    = 4291001
    case internalError      = 5001001
    case aiUnavailable      = 5031001
    case foodDBUnavailable  = 5031002
    case paymentUnavailable = 5031003
    case oauthNotConfigured = 5031004
    case authUnavailable    = 5031005
}

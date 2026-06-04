
//  DiaryService.swift
//  CalAI
//
//  §5 首页 Diary / §12 历史日期与日历

import Alamofire

enum DiaryService {
    // Diary
    case getDiary(date: String, view: String)       // GET    /diary                       §5.1
    case getEntries(date: String, groupBy: String)  // GET    /diary/entries               §5.2/5.3
    case deleteEntry(id: Int)                       // DELETE /diary/entries/{entry_id}    §5.4
    // Calendar
    case getCalendar(month: String)                 // GET    /diary/calendar              §12.1
    case getDateDetail(date: String)                // GET    /diary/date/{date}           §12.2
}

extension DiaryService: Requestable {

    var url: URLConvertible {
        let base = "\(NetworkConfig.baseURL)\(NetworkConfig.apiPrefix)"
        switch self {
        case let .getDiary(date, view):
            return "\(base)/diary?date=\(date)&view=\(view)"
        case let .getEntries(date, groupBy):
            return "\(base)/diary/entries?date=\(date)&group_by=\(groupBy)"
        case let .deleteEntry(id):
            return "\(base)/diary/entries/\(id)"
        case let .getCalendar(month):
            return "\(base)/diary/calendar?month=\(month)"
        case let .getDateDetail(date):
            return "\(base)/diary/date/\(date)"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .deleteEntry: return .delete
        default:           return .get
        }
    }

    var parameters: [String: Any]? { nil }

    var encoding: ParameterEncoding { URLEncoding.default }

    var headers: [String: String] { NetworkConfig.baseHeaders }
}

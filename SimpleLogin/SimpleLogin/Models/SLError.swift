//
//  SLError.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 01/02/2022.
//

import Foundation

enum SLError: Error {
    case emptyClipboard
    case invalidApiUrl(String)
    case invalidValidationCodeSyntax
    case missingApiKey
    case contactExists
    case unknown

    var localizedDescription: String {
        switch self {
        case .emptyClipboard:
            return "الحافظة فارغة"
        case .invalidApiUrl(let urlString):
            return "رابط واجهة البرمجة غير صالح: \(urlString)"
        case .invalidValidationCodeSyntax:
            return "صيغة رمز التحقق غير صالحة"
        case .missingApiKey:
            return "مفتاح واجهة البرمجة مفقود"
        case .contactExists:
            return "جهة الاتصال موجودة بالفعل"
        case .unknown:
            return "خطأ غير معروف"
        }
    }
}

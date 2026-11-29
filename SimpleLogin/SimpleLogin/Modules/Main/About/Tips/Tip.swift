//
//  Tip.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 02/02/2022.
//

import Foundation

// swiftlint:disable:next type_name
enum Tip {
    case touchId, faceId, contextMenu, fullScreen, shareExtension, keyboardExtension

    var title: String {
        switch self {
        case .touchId:
            return "بصمة الإصبع"
        case .faceId:
            return "بصمة الوجه"
        case .contextMenu:
            return "القائمة السياقية"
        case .fullScreen:
            return "وضع ملء الشاشة"
        case .shareExtension:
            return "إضافة المشاركة"
        case .keyboardExtension:
            return "إضافة لوحة المفاتيح"
        }
    }

    var description: String {
        switch self {
        case .touchId:
            return "احمِ التطبيق من الوصول غير المصرح به باستخدام بصمة الإصبع."
        case .faceId:
            return "احمِ التطبيق من الوصول غير المصرح به باستخدام بصمة الوجه."
        case .contextMenu:
            // swiftlint:disable:next line_length
            return "اضغط مطولًا على عنوان بديل لعرض خيارات إضافية بسرعة.\nجرّب ذلك على العنوان التجريبي أدناه."
        case .fullScreen:
            // swiftlint:disable:next line_length
            return "اعرض عنوانك البديل للآخرين بسهولة دون إملائه. اضغط على العنوان في صفحة التفاصيل أو اختر «عرض بملء الشاشة»."
        case .shareExtension:
            // swiftlint:disable:next line_length
            return "أنشئ عناوين بديلة دون مغادرة التطبيق الحالي. عند الحاجة إلى عنوان لموقع، شارك رابطه واختر هذا التطبيق."
        case .keyboardExtension:
            // swiftlint:disable:next line_length
            return "اكتب عناوينك البديلة دون فتح التطبيق. انتقل إلى الإعدادات ← عام ← لوحة المفاتيح ← لوحات المفاتيح لتفعيل لوحة المفاتيح ومنحها الوصول الكامل."
        }
    }

    var action: String? {
        switch self {
        case .touchId, .faceId, .contextMenu:
            return nil
        case .fullScreen, .shareExtension:
            return "جرّب الآن"
        case .keyboardExtension:
            return "فتح الإعدادات"
        }
    }

    var systemIconName: String {
        switch self {
        case .touchId:
            return "touchid"
        case .faceId:
            return "faceid"
        case .contextMenu:
            return "contextualmenu.and.cursorarrow"
        case .fullScreen:
            return "iphone"
        case .shareExtension:
            return "square.and.arrow.up"
        case .keyboardExtension:
            return "keyboard"
        }
    }
}

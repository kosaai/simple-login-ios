//
//  HowItWorkStep.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 26/02/2022.
//

import Foundation

enum HowItWorkStep {
    case one, two, three

    var title: String {
        switch self {
        case .one:
            return "استخدم العناوين البديلة في كل مكان"
        case .two:
            return "استقبل الرسائل بأمان في صندوق بريدك"
        case .three:
            return "أرسل الرسائل دون كشف بريدك الحقيقي"
        }
    }

    var description: String {
        switch self {
        case .one:
            return "عندما يطلب موقع بريدك الإلكتروني، استخدم عنوانًا بديلًا بدلًا من بريدك الحقيقي."
        case .two:
            return "تُحوّل الرسائل المرسلة إلى العنوان البديل إلى صندوق بريدك دون معرفة المرسل ببريدك الحقيقي."
        case .three:
            // swiftlint:disable:next line_length
            return "اضغط على «رد» للرد على رسالة محوّلة، وسيُرسل الرد من عنوانك البديل ويبقى بريدك الحقيقي مخفيًا.\nيمكنك أيضًا إرسال رسائل بسهولة من عنوانك البديل."
        }
    }

    var imageName: String {
        switch self {
        case .one:
            return "Step1"
        case .two:
            return "Step2"
        case .three:
            return "Step3"
        }
    }
}

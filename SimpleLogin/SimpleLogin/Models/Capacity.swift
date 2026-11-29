//
//  Capacity.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 25/02/2022.
//

import Foundation

struct Capacity: Identifiable {
    let id = UUID()
    let description: String
    var detail: String?
}

extension Capacity {
    static var fifteenAliases: Capacity {
        .init(description: "١٠ عناوين بديلة")
    }

    static var unlimitedBandWidth: Capacity {
        .init(description: "نقل بيانات غير محدود")
    }

    static var unlimitedReplySend: Capacity {
        .init(description: "ردود وإرسال غير محدود من العناوين البديلة")
    }

    static var oneMailbox: Capacity {
        .init(description: "صندوق بريد واحد")
    }

    static var browserExtensions: Capacity {
        .init(description: "إضافات المتصفح", detail: "كروم وفايرفوكس وسفاري")
    }

    static var totp: Capacity {
        .init(description: "حماية الحساب برموز تحقق مؤقتة ومصادقة الويب")
    }

    static var signWithSimpleLogin: Capacity {
        .init(description: "تسجيل الدخول باستخدام الخدمة")
    }

    static var everythingInFreePlan: Capacity {
        .init(description: "كل مزايا الباقة المجانية")
    }

    static var unlimitedAliases: Capacity {
        .init(description: "عناوين بديلة غير محدودة")
    }

    static var unlimitedMailboxes: Capacity {
        .init(description: "صناديق بريد غير محدودة")
    }

    static var unlimitedDomains: Capacity {
        .init(description: "نطاقات مخصصة غير محدودة",
              detail: "استخدم نطاقك الخاص لإنشاء عناوين مثل contact@your-domain.com")
    }

    static var catchAllDomain: Capacity {
        .init(description: "نطاق يستقبل جميع العناوين")
    }

    static var fiveSubdomains: Capacity {
        .init(description: "٥ نطاقات فرعية")
    }

    static var fiftyDirectories: Capacity {
        .init(description: "٥٠ مجلدًا أو اسم مستخدم")
    }

    static var pgp: Capacity {
        .init(description: "تشفير البريد بالمفتاح العام")
    }
}

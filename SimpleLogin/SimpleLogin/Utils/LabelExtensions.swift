//
//  LabelExtensions.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 17/02/2022.
//

import SwiftUI

extension Label where Title == Text, Icon == Image {
    static var activate: Label {
        Label("تفعيل", systemImage: "checkmark.circle")
    }

    static var copy: Label {
        Label("نسخ", systemImage: "doc.on.doc")
    }

    static var deactivate: Label {
        Label("تعطيل", systemImage: "circle.dashed")
    }

    static var delete: Label {
        Label("حذف", systemImage: "trash")
    }

    static var enterFullScreen: Label {
        Label("عرض بملء الشاشة", systemImage: "iphone")
    }

    static var pin: Label {
        Label("تثبيت", systemImage: "bookmark")
    }

    static var contacts: Label {
        Label("جهات الاتصال", systemImage: "paperplane")
    }

    static var unpin: Label {
        Label("إلغاء التثبيت", systemImage: "bookmark.slash")
    }
}

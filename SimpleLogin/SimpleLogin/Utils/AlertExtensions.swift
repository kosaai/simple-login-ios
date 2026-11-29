//
//  AlertExtensions.swift
//  SimpleLogin
//
//  Created by Nhon Nguyen on 19/02/2022.
//

import SimpleLoginPackage
import SwiftUI

extension Alert {
    static func deleteConfirmation(alias: Alias, onDelete: @escaping () -> Void) -> Alert {
        Alert(title: Text("حذف \(alias.email)؟"),
              message: Text("لا يمكن التراجع عن هذا الإجراء. يرجى التأكيد."),
              primaryButton: .destructive(Text("نعم، احذف العنوان البديل"), action: onDelete),
              secondaryButton: .cancel())
    }
}

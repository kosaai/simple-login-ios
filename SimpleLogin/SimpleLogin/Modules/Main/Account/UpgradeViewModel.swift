//
//  UpgradeViewModel.swift
//  SimpleLogin
//
//  Created by Thanh-Nhon Nguyen on 29/12/2021.
//

import Combine
import SimpleLoginPackage
import StoreKit
import SwiftyStoreKit

final class UpgradeViewModel: ObservableObject {
    @Published private(set) var isLoading = false
    @Published private(set) var monthlySubscription: SKProduct?
    @Published private(set) var yearlySubscription: SKProduct?
    @Published private(set) var isSubscribed = false
    @Published var error: Error?
    private var cancellables = Set<AnyCancellable>()
    private let session: Session

    init(session: Session) {
        self.session = session
    }

    func retrieveProductsInfo() {
        let productIds = Set(Subscription.allCases.map { $0.productId })
        SwiftyStoreKit.retrieveProductsInfo(productIds) { result in
            if let error = result.error {
                self.error = error
            } else {
                for product in result.retrievedProducts {
                    switch product.productIdentifier {
                    case Subscription.monthly.productId: self.monthlySubscription = product
                    case Subscription.yearly.productId: self.yearlySubscription = product
                    default: break
                    }
                }
            }
        }
    }

    func subscribeYearly() {
        purchase(yearlySubscription)
    }

    func subscribeMonthly() {
        purchase(monthlySubscription)
    }

    func restorePurchase() {
        fetchAndSendReceipt()
    }

    private func purchase(_ product: SKProduct?) {
        guard let product = product, !isLoading else { return }
        isLoading = true
        SwiftyStoreKit.purchaseProduct(product) { [weak self] result in
            guard let self = self else { return }
            self.isLoading = false
            switch result {
            case .success:
                self.fetchAndSendReceipt()
            case .error(let error):
                self.error = error
            case .deferred:
                break
            }
        }
    }

    private func fetchAndSendReceipt() {
        isLoading = true
        SwiftyStoreKit.fetchReceipt(forceRefresh: false) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let receiptData):
                let encryptedReceipt = receiptData.base64EncodedString()
                Task { @MainActor in
                    defer { self.isLoading = false }
                    do {
                        let processPaymentEndpoint = ProcessPaymentEndpoint(apiKey: self.session.apiKey.value,
                                                                            receiptData: encryptedReceipt,
                                                                            isMacApp: false)
                        _ = try await self.session.execute(processPaymentEndpoint)
                        self.isSubscribed = true
                    } catch {
                        self.error = error
                    }
                }

            case .error(let error):
                self.isLoading = false
                self.error = error
            }
        }
    }
}

enum Subscription: CaseIterable {
    case monthly, yearly

    var productId: String {
        switch self {
        case .monthly: return "io.simplelogin.ios_app.subscription.premium.monthly"
        case .yearly: return "io.simplelogin.ios_app.subscription.premium.yearly"
        }
    }
}

extension SKProduct {
    var localizedPrice: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = priceLocale
        return formatter.string(from: price) ?? "\(price)"
    }
}

extension SKError.Code {
    var localizedDescription: String {
        switch self {
        case .clientInvalid:
            return "لا يُسمح لك بتنفيذ هذا الإجراء"
        case .paymentCancelled:
            return "أُلغي طلب الدفع"
        case .paymentInvalid:
            return "لم يتعرف متجر التطبيقات على أحد معلمات الدفع"
        case .paymentNotAllowed:
            return "لا يُسمح لك بتفويض المدفوعات"
        case .storeProductNotAvailable:
            return "المنتج المطلوب غير متاح في المتجر"
        case .cloudServicePermissionDenied:
            return "لم تسمح بالوصول إلى معلومات الخدمة السحابية"
        case .cloudServiceNetworkConnectionFailed:
            return "تعذر اتصال الجهاز بالشبكة"
        case .cloudServiceRevoked:
            return "ألغيت الإذن باستخدام الخدمة السحابية"
        case .privacyAcknowledgementRequired:
            return "لم توافق بعد على سياسة خصوصية آبل للموسيقى"
        case .unauthorizedRequestData:
            return "يحاول التطبيق استخدام خاصية لا يملك الصلاحية المطلوبة لها"
        case .invalidOfferIdentifier:
            return "معرّف العرض غير موجود أو غير نشط"
        case .invalidOfferPrice:
            return "سعر المنتج في المتجر لم يعد صالحًا"
        case .invalidSignature:
            return "توقيع خصم الدفع غير صالح"
        case .missingOfferParams:
            return "بعض معلمات خصم الدفع مفقودة"
        case .ineligibleForOffer:
            return "تعذر التحقق من أهلية عرض الاشتراك"
        case .overlayCancelled:
            return "أُلغي العرض"
        case .overlayInvalidConfiguration:
            return "إعداد العرض غير صالح"
        case .overlayPresentedInBackgroundScene:
            return "تم تقديم العرض في نافذة بالخلفية"
        case .overlayTimeout:
            return "انتهت مهلة العرض"
        case .unsupportedPlatform:
            return "المنصة الحالية لا تدعم هذا العرض"
        case .unknown:
            return "خطأ غير معروف في المتجر (\(self.rawValue))"
        @unknown default:
            return "خطأ غير معروف في المتجر (\(self.rawValue))"
        }
    }
}

// Copyright (c) 2023 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

struct XcodeSignedDataVerifierTests {
    
    private let XCODE_BUNDLE_ID = "com.example.naturelab.backyardbirds.example"

    @Test func xcodeSignedAppTransaction() async throws {
        let verifier = TestingUtility.getSignedDataVerifier(.xcode, XCODE_BUNDLE_ID)
        let encodedAppTransaction = TestingUtility.readFile("resources/xcode/xcode-signed-app-transaction")

        let verifiedAppTransaction = await verifier.verifyAndDecodeAppTransaction(signedAppTransaction: encodedAppTransaction)
        
        guard case .valid(let appTransaction) = verifiedAppTransaction else {
            Issue.record()
            return
        }

        #expect(appTransaction.appAppleId == nil)
        #expect(XCODE_BUNDLE_ID == appTransaction.bundleId)
        #expect("1" == appTransaction.applicationVersion)
        #expect(appTransaction.versionExternalIdentifier == nil)
        compareXcodeDates(Date(timeIntervalSince1970: -62135769600), appTransaction.originalPurchaseDate)
        #expect("1" == appTransaction.originalApplicationVersion)
        #expect("cYUsXc53EbYc0pOeXG5d6/31LGHeVGf84sqSN0OrJi5u/j2H89WWKgS8N0hMsMlf" == appTransaction.deviceVerification)
        #expect(UUID(uuidString: "48c8b92d-ce0d-4229-bedf-e61b4f9cfc92") == appTransaction.deviceVerificationNonce)
        #expect(appTransaction.preorderDate == nil)
        #expect(.xcode == appTransaction.receiptType)
        #expect("Xcode" == appTransaction.rawReceiptType)
        confirmCodableInternallyConsistentForXcode(appTransaction)
    }

    @Test func xcodeSignedTransaction() async throws {
        let verifier = TestingUtility.getSignedDataVerifier(.xcode, XCODE_BUNDLE_ID)
        let encodedTransaction = TestingUtility.readFile("resources/xcode/xcode-signed-transaction")

        let verifiedTransaction = await verifier.verifyAndDecodeTransaction(signedTransaction: encodedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            Issue.record()
            return
        }

        #expect("0" == transaction.originalTransactionId)
        #expect("0" == transaction.transactionId)
        #expect("0" == transaction.webOrderLineItemId)
        #expect(XCODE_BUNDLE_ID == transaction.bundleId)
        #expect("pass.premium" == transaction.productId)
        #expect("6F3A93AB" == transaction.subscriptionGroupIdentifier)
        compareXcodeDates(Date(timeIntervalSince1970: 1697679936.049), transaction.purchaseDate)
        compareXcodeDates(Date(timeIntervalSince1970: 1697679936.049), transaction.originalPurchaseDate)
        compareXcodeDates(Date(timeIntervalSince1970: 1700358336.049), transaction.expiresDate)
        #expect(1 == transaction.quantity)
        #expect(ProductType.autoRenewableSubscription == transaction.type)
        #expect("Auto-Renewable Subscription" == transaction.rawType)
        #expect(transaction.appAccountToken == nil)
        #expect(InAppOwnershipType.purchased == transaction.inAppOwnershipType)
        #expect("PURCHASED" == transaction.rawInAppOwnershipType)
        compareXcodeDates(Date(timeIntervalSince1970: 1697679936.056), transaction.signedDate)
        #expect(transaction.revocationReason == nil)
        #expect(transaction.revocationDate == nil)
        #expect(false == transaction.isUpgraded)
        #expect(OfferType.introductoryOffer == transaction.offerType)
        #expect(1 == transaction.rawOfferType)
        #expect(transaction.offerIdentifier == nil)
        #expect(AppStoreEnvironment.xcode == transaction.environment)
        #expect("Xcode" == transaction.rawEnvironment)
        #expect("USA" == transaction.storefront)
        #expect("143441" == transaction.storefrontId)
        #expect(TransactionReason.purchase == transaction.transactionReason)
        #expect("PURCHASE" == transaction.rawTransactionReason)
        confirmCodableInternallyConsistentForXcode(transaction)
    }

    @Test func xcodeSignedRenewalInfo() async throws {
        let verifier = TestingUtility.getSignedDataVerifier(.xcode, XCODE_BUNDLE_ID)
        let encodedRenewalInfo = TestingUtility.readFile("resources/xcode/xcode-signed-renewal-info")

        let verifiedRenewalInfo = await verifier.verifyAndDecodeRenewalInfo(signedRenewalInfo: encodedRenewalInfo)
        
        guard case .valid(let renewalInfo) = verifiedRenewalInfo else {
            Issue.record()
            return
        }

        #expect(renewalInfo.expirationIntent == nil)
        #expect("0" == renewalInfo.originalTransactionId)
        #expect("pass.premium" == renewalInfo.autoRenewProductId)
        #expect("pass.premium" == renewalInfo.productId)
        #expect(AutoRenewStatus.on == renewalInfo.autoRenewStatus)
        #expect(1 == renewalInfo.rawAutoRenewStatus)
        #expect(renewalInfo.isInBillingRetryPeriod == nil)
        #expect(renewalInfo.priceIncreaseStatus == nil)
        #expect(renewalInfo.gracePeriodExpiresDate == nil)
        #expect(renewalInfo.offerType == nil)
        #expect(renewalInfo.offerIdentifier == nil)
        compareXcodeDates(Date(timeIntervalSince1970: 1697679936.711), renewalInfo.signedDate)
        #expect(AppStoreEnvironment.xcode == renewalInfo.environment)
        #expect("Xcode" == renewalInfo.rawEnvironment)
        compareXcodeDates(Date(timeIntervalSince1970: 1697679936.049), renewalInfo.recentSubscriptionStartDate)
        compareXcodeDates(Date(timeIntervalSince1970: 1700358336.049), renewalInfo.renewalDate)
        confirmCodableInternallyConsistentForXcode(renewalInfo)
    }

    @Test func xcodeSignedAppTransactionWithProductionEnvironment() async throws {
        let verifier = TestingUtility.getSignedDataVerifier(.production, XCODE_BUNDLE_ID)
        let encodedAppTransaction = TestingUtility.readFile("resources/xcode/xcode-signed-app-transaction")
        let verifiedAppTransaction = await verifier.verifyAndDecodeAppTransaction(signedAppTransaction: encodedAppTransaction)
        switch verifiedAppTransaction {
        case .valid(_):
            Issue.record()
        case .invalid(let error):
            // Without a valid x5c header this won't even pass formatting checks
            #expect(VerificationError.INVALID_JWT_FORMAT == error)
        }
    }
    
    // Xcode-generated dates are not well formed, therefore we only compare to ms precision
    private func compareXcodeDates(_ first: Date, _ second: Date?) {
        #expect(floor((first.timeIntervalSince1970 * 1000)) == floor(((second?.timeIntervalSince1970 ?? 0.0) * 1000)))
    }
    
    private func confirmCodableInternallyConsistentForXcode<T>(_ codable: T) where T : Codable, T : Equatable {
        let type = type(of: codable)
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .millisecondsSince1970
        let encoded = try! encoder.encode(codable)
        let parsedValue = try! getJsonDecoder().decode(type, from: encoded)
        #expect((try! JSONSerialization.jsonObject(with: encoder.encode(parsedValue)) as! NSDictionary) == (try! JSONSerialization.jsonObject(with: encoded) as! NSDictionary))
        #expect(parsedValue == (try! getJsonDecoder().decode(type, from: encoder.encode(parsedValue))))
        #expect((try! JSONSerialization.jsonObject(with: getJsonEncoder().encode(codable)) as! NSDictionary) == (try! JSONSerialization.jsonObject(with: encoded) as! NSDictionary))
    }
}

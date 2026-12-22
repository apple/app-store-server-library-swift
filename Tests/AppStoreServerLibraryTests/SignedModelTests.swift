// Copyright (c) 2023 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

struct SignedModelTests {
    
    @Test func notificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)
        
        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.subscribed == notification.notificationType)
        #expect("SUBSCRIBED" == notification.rawNotificationType)
        #expect(Subtype.initialBuy == notification.subtype)
        #expect("INITIAL_BUY" == notification.rawSubtype)
        #expect("002e14d5-51f5-4503-b5a8-c3a1af68eb20" == notification.notificationUUID)
        #expect("2.0" == notification.version)
        #expect(Date(timeIntervalSince1970: 1698148900) == notification.signedDate)
        #expect(notification.data != nil)
        #expect(notification.summary == nil)
        #expect(notification.externalPurchaseToken == nil)
        #expect(AppStoreEnvironment.localTesting == notification.data!.environment)
        #expect("LocalTesting" == notification.data!.rawEnvironment)
        #expect(41234 == notification.data!.appAppleId)
        #expect("com.example" == notification.data!.bundleId)
        #expect("1.2.3" == notification.data!.bundleVersion)
        #expect("signed_transaction_info_value" == notification.data!.signedTransactionInfo)
        #expect("signed_renewal_info_value" == notification.data!.signedRenewalInfo)
        #expect(Status.active == notification.data!.status)
        #expect(1 == notification.data!.rawStatus)
        #expect(notification.data!.consumptionRequestReason == nil)
        #expect(notification.data!.rawConsumptionRequestReason == nil)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    @Test func consumptionRequestNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedConsumptionRequestNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)
        
        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.consumptionRequest == notification.notificationType)
        #expect("CONSUMPTION_REQUEST" == notification.rawNotificationType)
        #expect(notification.subtype == nil)
        #expect(notification.rawSubtype == nil)
        #expect("002e14d5-51f5-4503-b5a8-c3a1af68eb20" == notification.notificationUUID)
        #expect("2.0" == notification.version)
        #expect(Date(timeIntervalSince1970: 1698148900) == notification.signedDate)
        #expect(notification.data != nil)
        #expect(notification.summary == nil)
        #expect(notification.externalPurchaseToken == nil)
        #expect(AppStoreEnvironment.localTesting == notification.data!.environment)
        #expect("LocalTesting" == notification.data!.rawEnvironment)
        #expect(41234 == notification.data!.appAppleId)
        #expect("com.example" == notification.data!.bundleId)
        #expect("1.2.3" == notification.data!.bundleVersion)
        #expect("signed_transaction_info_value" == notification.data!.signedTransactionInfo)
        #expect("signed_renewal_info_value" == notification.data!.signedRenewalInfo)
        #expect(Status.active == notification.data!.status)
        #expect(1 == notification.data!.rawStatus)
        #expect(ConsumptionRequestReason.unintendedPurchase == notification.data!.consumptionRequestReason)
        #expect("UNINTENDED_PURCHASE" == notification.data!.rawConsumptionRequestReason)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    @Test func summaryNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedSummaryNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)
        
        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.renewalExtension == notification.notificationType)
        #expect("RENEWAL_EXTENSION" == notification.rawNotificationType)
        #expect(Subtype.summary == notification.subtype)
        #expect("SUMMARY" == notification.rawSubtype)
        #expect("002e14d5-51f5-4503-b5a8-c3a1af68eb20" == notification.notificationUUID)
        #expect("2.0" == notification.version)
        #expect(Date(timeIntervalSince1970: 1698148900) == notification.signedDate)
        #expect(notification.data == nil)
        #expect(notification.summary != nil)
        #expect(notification.externalPurchaseToken == nil)
        #expect(AppStoreEnvironment.localTesting == notification.summary!.environment)
        #expect("LocalTesting" == notification.summary!.rawEnvironment)
        #expect(41234 == notification.summary!.appAppleId)
        #expect("com.example" == notification.summary!.bundleId)
        #expect("com.example.product" == notification.summary!.productId)
        #expect(UUID(uuidString: "efb27071-45a4-4aca-9854-2a1e9146f265") == notification.summary!.requestIdentifier)
        #expect(["CAN", "USA", "MEX"] == notification.summary!.storefrontCountryCodes)
        #expect(5 == notification.summary!.succeededCount)
        #expect(2 == notification.summary!.failedCount)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }
    
    @Test func externalPurchaseTokenNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedExternalPurchaseTokenNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { bundleId, appAppleId, environment in
            #expect("com.example" == bundleId)
            #expect(55555 == appAppleId)
            #expect(.production == environment)
            return nil
        }
        
        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.externalPurchaseToken == notification.notificationType)
        #expect("EXTERNAL_PURCHASE_TOKEN" == notification.rawNotificationType)
        #expect(Subtype.unreported == notification.subtype)
        #expect("UNREPORTED" == notification.rawSubtype)
        #expect("002e14d5-51f5-4503-b5a8-c3a1af68eb20" == notification.notificationUUID)
        #expect("2.0" == notification.version)
        #expect(Date(timeIntervalSince1970: 1698148900) == notification.signedDate)
        #expect(notification.data == nil)
        #expect(notification.summary == nil)
        #expect(notification.externalPurchaseToken != nil)
        #expect("b2158121-7af9-49d4-9561-1f588205523e" == notification.externalPurchaseToken!.externalPurchaseId)
        #expect(Date(timeIntervalSince1970: 1698148950) == notification.externalPurchaseToken!.tokenCreationDate)
        #expect(55555 == notification.externalPurchaseToken!.appAppleId)
        #expect("com.example" == notification.externalPurchaseToken!.bundleId)
        #expect(TokenType.acquisition == notification.externalPurchaseToken!.tokenType)
        #expect("ACQUISITION" == notification.externalPurchaseToken!.rawTokenType)
        #expect(Date(timeIntervalSince1970: 1698149000) == notification.externalPurchaseToken!.tokenExpirationDate)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }
    
    @Test func externalPurchaseTokenNotificationWithoutRequiredFieldIsInvalid() async throws {
        let payload = TestingUtility.readJsonObject("resources/models/signedExternalPurchaseTokenNotification.json")
        for key in ["externalPurchaseId", "tokenCreationDate", "appAppleId", "bundleId"] {
            var notification = payload
            var externalPurchaseToken = notification["externalPurchaseToken"] as! [String: Any]
            externalPurchaseToken.removeValue(forKey: key)
            notification["externalPurchaseToken"] = externalPurchaseToken
            let signedNotification = TestingUtility.createSignedDataFromJsonString(String(decoding: try JSONSerialization.data(withJSONObject: notification), as: UTF8.self))

            let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { _, _, _ in
                Issue.record()
                return nil
            }
            #expect(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT) == verifiedNotification)
        }
    }

    @Test func externalPurchaseTokenSandboxNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedExternalPurchaseTokenSandboxNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { bundleId, appAppleId, environment in
            #expect("com.example" == bundleId)
            #expect(55555 == appAppleId)
            #expect(.sandbox == environment)
            return nil
        }
        
        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.externalPurchaseToken == notification.notificationType)
        #expect("EXTERNAL_PURCHASE_TOKEN" == notification.rawNotificationType)
        #expect(Subtype.unreported == notification.subtype)
        #expect("UNREPORTED" == notification.rawSubtype)
        #expect("002e14d5-51f5-4503-b5a8-c3a1af68eb20" == notification.notificationUUID)
        #expect("2.0" == notification.version)
        #expect(Date(timeIntervalSince1970: 1698148900) == notification.signedDate)
        #expect(notification.data == nil)
        #expect(notification.summary == nil)
        #expect(notification.externalPurchaseToken != nil)
        #expect("SANDBOX_b2158121-7af9-49d4-9561-1f588205523e" == notification.externalPurchaseToken!.externalPurchaseId)
        #expect(Date(timeIntervalSince1970: 1698148950) == notification.externalPurchaseToken!.tokenCreationDate)
        #expect(55555 == notification.externalPurchaseToken!.appAppleId)
        #expect("com.example" == notification.externalPurchaseToken!.bundleId)
        #expect(TokenType.acquisition == notification.externalPurchaseToken!.tokenType)
        #expect("ACQUISITION" == notification.externalPurchaseToken!.rawTokenType)
        #expect(Date(timeIntervalSince1970: 1698149000) == notification.externalPurchaseToken!.tokenExpirationDate)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    @Test func externalPurchaseTokenCoreTechnologyNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedExternalPurchaseTokenCoreTechnologyNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { bundleId, appAppleId, environment in
            #expect("com.example" == bundleId)
            #expect(55555 == appAppleId)
            #expect(.production == environment)
            return nil
        }

        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.externalPurchaseToken == notification.notificationType)
        #expect(Subtype.unreported == notification.subtype)
        #expect(notification.externalPurchaseToken != nil)
        #expect("b2158121-7af9-49d4-9561-1f588205523e" == notification.externalPurchaseToken!.externalPurchaseId)
        #expect(TokenType.coreTechnology == notification.externalPurchaseToken!.tokenType)
        #expect("CORE_TECHNOLOGY" == notification.externalPurchaseToken!.rawTokenType)
        #expect(notification.externalPurchaseToken!.tokenExpirationDate == nil)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }
    
    @Test func transactionDecoding() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransaction.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            Issue.record()
            return
        }

        #expect("12345" == transaction.originalTransactionId)
        #expect("23456" == transaction.transactionId)
        #expect("34343" == transaction.webOrderLineItemId)
        #expect("com.example" == transaction.bundleId)
        #expect("com.example.product" == transaction.productId)
        #expect("55555" == transaction.subscriptionGroupIdentifier)
        #expect(Date(timeIntervalSince1970: 1698148800) == transaction.originalPurchaseDate)
        #expect(Date(timeIntervalSince1970: 1698148900) == transaction.purchaseDate)
        #expect(Date(timeIntervalSince1970: 1698148950) == transaction.revocationDate)
        #expect(Date(timeIntervalSince1970: 1698149000) == transaction.expiresDate)
        #expect(1 == transaction.quantity)
        #expect(ProductType.autoRenewableSubscription == transaction.type)
        #expect("Auto-Renewable Subscription" == transaction.rawType)
        #expect(UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138") == transaction.appAccountToken)
        #expect(InAppOwnershipType.purchased == transaction.inAppOwnershipType)
        #expect("PURCHASED" == transaction.rawInAppOwnershipType)
        #expect(Date(timeIntervalSince1970: 1698148900) == transaction.signedDate)
        #expect(RevocationReason.refundedDueToIssue == transaction.revocationReason)
        #expect(1 == transaction.rawRevocationReason)
        #expect("abc.123" == transaction.offerIdentifier)
        #expect(true == transaction.isUpgraded)
        #expect(OfferType.introductoryOffer == transaction.offerType)
        #expect(1 == transaction.rawOfferType)
        #expect("USA" == transaction.storefront)
        #expect("143441" == transaction.storefrontId)
        #expect(TransactionReason.purchase == transaction.transactionReason)
        #expect("PURCHASE" == transaction.rawTransactionReason)
        #expect(AppStoreEnvironment.localTesting == transaction.environment)
        #expect("LocalTesting" == transaction.rawEnvironment)
        #expect(10990 == transaction.price)
        #expect("USD" == transaction.currency)
        #expect(OfferDiscountType.payAsYouGo == transaction.offerDiscountType)
        #expect("PAY_AS_YOU_GO" == transaction.rawOfferDiscountType)
        #expect("71134" == transaction.appTransactionId)
        #expect("P1Y" == transaction.offerPeriod)
        #expect(transaction.advancedCommerceInfo != nil)
        let info = transaction.advancedCommerceInfo!
        #expect(info.descriptors != nil)
        #expect("Premium Plan" == info.descriptors!.description)
        #expect("Premium" == info.descriptors!.displayName)
        #expect(1500 == info.estimatedTax)
        #expect(AdvancedCommercePeriod.p1M == info.period)
        #expect("P1M" == info.rawPeriod)
        #expect("ref-12345" == info.requestReferenceId)
        #expect("TAX_CODE_1" == info.taxCode)
        #expect(8490 == info.taxExclusivePrice)
        #expect("0.15" == info.taxRate)
        #expect(info.items != nil)
        #expect(1 == info.items!.count)
        let acItem = info.items![0]
        #expect("com.example.sku.premium" == acItem.sku)
        #expect("Premium feature" == acItem.description)
        #expect("Premium Feature" == acItem.displayName)
        #expect(acItem.offer != nil)
        #expect(AdvancedCommerceOfferPeriod.p1M == acItem.offer!.period)
        #expect("P1M" == acItem.offer!.rawPeriod)
        #expect(3 == acItem.offer!.periodCount)
        #expect(4990 == acItem.offer!.price)
        #expect(AdvancedCommerceOfferReason.acquisition == acItem.offer!.reason)
        #expect("ACQUISITION" == acItem.offer!.rawReason)
        #expect(9990 == acItem.price)
        #expect(Date(timeIntervalSince1970: 1698149200) == acItem.revocationDate)
        #expect(acItem.refunds != nil)
        #expect(1 == acItem.refunds!.count)
        let refund = acItem.refunds![0]
        #expect(5000 == refund.refundAmount)
        #expect(Date(timeIntervalSince1970: 1698149100) == refund.refundDate)
        #expect(AdvancedCommerceRefundReason.fulfillmentIssue == refund.refundReason)
        #expect("FULFILLMENT_ISSUE" == refund.rawRefundReason)
        #expect(AdvancedCommerceRefundType.prorated == refund.refundType)
        #expect("PRORATED" == refund.rawRefundType)
        #expect(BillingPlanType.monthly == transaction.billingPlanType)
        #expect("MONTHLY" == transaction.rawBillingPlanType)
        #expect(transaction.commitmentInfo != nil)
        let txnCommitment = transaction.commitmentInfo!
        #expect(3 == txnCommitment.billingPeriodNumber)
        #expect(Date(timeIntervalSince1970: 1698150000) == txnCommitment.commitmentExpiresDate)
        #expect(119880 == txnCommitment.commitmentPrice)
        #expect(12 == txnCommitment.totalBillingPeriods)
        #expect("11111" == transaction.previousOriginalTransactionId)
        #expect(AdditionalTransactionReason.seatAddition == transaction.additionalTransactionReason)
        #expect("SEAT_ADDITION" == transaction.rawAdditionalTransactionReason)
        #expect(transaction.multiSeatInfo != nil)
        #expect(InvitationManagement.developer == transaction.multiSeatInfo!.invitationManagement)
        #expect("DEVELOPER" == transaction.multiSeatInfo!.rawInvitationManagement)
        #expect([MultiSeatPriceTier(price: 4990, quantity: 5)] == transaction.multiSeatInfo!.priceTiers)
        #expect(1 == transaction.multiSeatInfo!.revokedSeatQuantity)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    ///The payload of a JWS is always UTF-8 encoded, so decoding it must not depend on the default charset of the platform.
    ///The expected values below are written as escape sequences so that this test does not depend on the encoding
    ///used to compile it either.
    @Test func nonAsciiDataDecodingIsIndependentOfTheDefaultCharset() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransactionWithNonAsciiData.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            Issue.record()
            return
        }

        let advancedCommerceInfo = transaction.advancedCommerceInfo!
        #expect("Abonnement Caf\u{00e9} \u{2014} 5,99 \u{20ac} par mois" == advancedCommerceInfo.descriptors!.description)
        #expect("Caf\u{00e9} Premium" == advancedCommerceInfo.descriptors!.displayName)
        #expect("\u{30d7}\u{30ec}\u{30df}\u{30a2}\u{30e0}\u{6a5f}\u{80fd}" == advancedCommerceInfo.items![0].description)
        #expect("\u{30d7}\u{30ec}\u{30df}\u{30a2}\u{30e0}" == advancedCommerceInfo.items![0].displayName)
    }

    @Test func transactionWithRevocationDecoding() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransactionWithRevocation.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            Issue.record()
            return
        }

        #expect("12345" == transaction.originalTransactionId)
        #expect("23456" == transaction.transactionId)
        #expect("34343" == transaction.webOrderLineItemId)
        #expect("com.example" == transaction.bundleId)
        #expect("com.example.product" == transaction.productId)
        #expect("55555" == transaction.subscriptionGroupIdentifier)
        #expect(Date(timeIntervalSince1970: 1698148800) == transaction.originalPurchaseDate)
        #expect(Date(timeIntervalSince1970: 1698148900) == transaction.purchaseDate)
        #expect(Date(timeIntervalSince1970: 1698148950) == transaction.revocationDate)
        #expect(Date(timeIntervalSince1970: 1698149000) == transaction.expiresDate)
        #expect(1 == transaction.quantity)
        #expect(ProductType.autoRenewableSubscription == transaction.type)
        #expect("Auto-Renewable Subscription" == transaction.rawType)
        #expect(UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138") == transaction.appAccountToken)
        #expect(InAppOwnershipType.purchased == transaction.inAppOwnershipType)
        #expect("PURCHASED" == transaction.rawInAppOwnershipType)
        #expect(Date(timeIntervalSince1970: 1698148900) == transaction.signedDate)
        #expect(RevocationReason.refundedDueToIssue == transaction.revocationReason)
        #expect(1 == transaction.rawRevocationReason)
        #expect("abc.123" == transaction.offerIdentifier)
        #expect(true == transaction.isUpgraded)
        #expect(OfferType.introductoryOffer == transaction.offerType)
        #expect(1 == transaction.rawOfferType)
        #expect("USA" == transaction.storefront)
        #expect("143441" == transaction.storefrontId)
        #expect(TransactionReason.purchase == transaction.transactionReason)
        #expect("PURCHASE" == transaction.rawTransactionReason)
        #expect(AppStoreEnvironment.localTesting == transaction.environment)
        #expect("LocalTesting" == transaction.rawEnvironment)
        #expect(10990 == transaction.price)
        #expect("USD" == transaction.currency)
        #expect(OfferDiscountType.payAsYouGo == transaction.offerDiscountType)
        #expect("PAY_AS_YOU_GO" == transaction.rawOfferDiscountType)
        #expect("71134" == transaction.appTransactionId)
        #expect("P1Y" == transaction.offerPeriod)
        #expect(RevocationType.refundProrated == transaction.revocationType)
        #expect("REFUND_PRORATED" == transaction.rawRevocationType)
        #expect(50000 == transaction.revocationPercentage)
        #expect(transaction.previousOriginalTransactionId == nil)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    @Test func transactionWithAssignmentRevocationDecoding() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransactionWithAssignmentRevocation.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            Issue.record()
            return
        }

        #expect("12345" == transaction.originalTransactionId)
        #expect("23456" == transaction.transactionId)
        #expect(5 == transaction.quantity)
        #expect(InAppOwnershipType.assigned == transaction.inAppOwnershipType)
        #expect("ASSIGNED" == transaction.rawInAppOwnershipType)
        #expect(Date(timeIntervalSince1970: 1698148950) == transaction.revocationDate)
        #expect(RevocationType.assignmentRevoke == transaction.revocationType)
        #expect("ASSIGNMENT_REVOKE" == transaction.rawRevocationType)
        #expect(transaction.revocationReason == nil)
        #expect(transaction.revocationPercentage == nil)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    @Test func advancedCommerceOfferOrDescriptorsWithoutAFieldIsInvalidInTransaction() async throws {
        for (object, key) in Self.advancedCommerceRequiredKeys {
            let signedTransaction = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedTransaction.json", removing: key, from: object))

            let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

            #expect(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT) == verifiedTransaction)
        }
    }

    @Test func advancedCommerceOfferOrDescriptorsWithoutAFieldIsInvalidInRenewalInfo() async throws {
        for (object, key) in Self.advancedCommerceRequiredKeys {
            let signedRenewalInfo = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedRenewalInfo.json", removing: key, from: object))

            let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: signedRenewalInfo)

            #expect(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT) == verifiedRenewalInfo)
        }
    }

    @Test func advancedCommerceTransactionWithoutDescriptorsAndOfferDecodes() async throws {
        var payload = TestingUtility.readJsonObject("resources/models/signedTransaction.json")
        var advancedCommerceInfo = payload["advancedCommerceInfo"] as! [String: Any]
        advancedCommerceInfo.removeValue(forKey: "descriptors")
        advancedCommerceInfo.removeValue(forKey: "period")
        var items = advancedCommerceInfo["items"] as! [[String: Any]]
        items[0].removeValue(forKey: "offer")
        advancedCommerceInfo["items"] = items
        payload["advancedCommerceInfo"] = advancedCommerceInfo
        let signedTransaction = TestingUtility.createSignedDataFromJsonString(String(decoding: try JSONSerialization.data(withJSONObject: payload), as: UTF8.self))

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            Issue.record()
            return
        }
        let info = transaction.advancedCommerceInfo!
        #expect(info.descriptors == nil)
        #expect(info.items![0].offer == nil)
        #expect("com.example.sku.premium" == info.items![0].sku)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    private static var advancedCommerceBundleItem: [String: Any] { [
        "SKU": "com.example.sku.news", "description": "Daily news", "displayName": "News", "price": 4990, "taxCode": "C003-00-1",
        "appAppleId": 1234567890, "appleProductId": "com.example.news", "previousTransactionId": "2000000000000001"] }
    private static var advancedCommercePartners: [[String: Any]] { [["id": "partner-1", "name": "Partner One"]] }
    private static var advancedCommerceSeatPriceTiers: [[String: Any]] { [["maximumSeatQuantity": 5, "price": 9990], ["price": 7990]] }

    private func advancedCommerceItemPayload(_ path: String, setting values: [String: Any], refund: [String: Any]? = nil) throws -> String {
        var payload = TestingUtility.readJsonObject(path)
        var advancedCommerceInfo = payload["advancedCommerceInfo"] as! [String: Any]
        var items = advancedCommerceInfo["items"] as! [[String: Any]]
        for (key, value) in values {
            items[0][key] = value
        }
        if let refund = refund {
            var refunds = items[0]["refunds"] as! [[String: Any]]
            for (key, value) in refund {
                refunds[0][key] = value
            }
            items[0]["refunds"] = refunds
        }
        advancedCommerceInfo["items"] = items
        payload["advancedCommerceInfo"] = advancedCommerceInfo
        return String(decoding: try JSONSerialization.data(withJSONObject: payload), as: UTF8.self)
    }

    private func assertAdvancedCommerceBundleItemAndPartners(_ bundleItem: AdvancedCommerceBundleItem?, _ partners: [AdvancedCommercePartner]?, sourceLocation: SourceLocation = #_sourceLocation) throws {
        #expect(try AdvancedCommerceBundleItem(sku: "com.example.sku.news", description: "Daily news", displayName: "News", price: 4990, appAppleId: 1234567890, appleProductId: "com.example.news", previousTransactionId: "2000000000000001", taxCode: "C003-00-1") == bundleItem, sourceLocation: sourceLocation)
        #expect([AdvancedCommercePartner(id: "partner-1", name: "Partner One")] == partners, sourceLocation: sourceLocation)
    }

    @Test func advancedCommerceTransactionBundleItemPartnersSeatPriceTiersAndRevokedSeatQuantityDecode() async throws {
        let payload = try advancedCommerceItemPayload("resources/models/signedTransaction.json", setting: [
            "bundleItem": Self.advancedCommerceBundleItem, "partners": Self.advancedCommercePartners, "seatPriceTiers": Self.advancedCommerceSeatPriceTiers,
        ], refund: ["revokedSeatQuantity": 2])

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: TestingUtility.createSignedDataFromJsonString(payload))

        guard case .valid(let transaction) = verifiedTransaction else {
            Issue.record()
            return
        }
        let item = transaction.advancedCommerceInfo!.items![0]
        try assertAdvancedCommerceBundleItemAndPartners(item.bundleItem, item.partners)
        #expect([try AdvancedCommerceSeatPriceTier(price: 9990, maximumSeatQuantity: 5), try AdvancedCommerceSeatPriceTier(price: 7990)] == item.seatPriceTiers)
        #expect(2 == item.refunds![0].revokedSeatQuantity)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    @Test func advancedCommerceRenewalInfoBundleItemPartnersAndSeatRenewalPriceTiersDecode() async throws {
        let payload = try advancedCommerceItemPayload("resources/models/signedRenewalInfo.json", setting: [
            "bundleItem": Self.advancedCommerceBundleItem, "partners": Self.advancedCommercePartners, "seatRenewalPriceTiers": Self.advancedCommerceSeatPriceTiers,
        ])

        let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: TestingUtility.createSignedDataFromJsonString(payload))

        guard case .valid(let renewalInfo) = verifiedRenewalInfo else {
            Issue.record()
            return
        }
        let item = renewalInfo.advancedCommerceInfo!.items![0]
        try assertAdvancedCommerceBundleItemAndPartners(item.bundleItem, item.partners)
        #expect([try AdvancedCommerceSeatPriceTier(price: 9990, maximumSeatQuantity: 5), try AdvancedCommerceSeatPriceTier(price: 7990)] == item.seatRenewalPriceTiers)
        TestingUtility.confirmCodableInternallyConsistent(renewalInfo)
    }

    @Test func advancedCommerceSeatPriceTiersOutsideTheLimitsAreInvalid() async throws {
        let tooManyTiers = Array(repeating: ["price": 7990], count: 6)
        let transaction = try advancedCommerceItemPayload("resources/models/signedTransaction.json", setting: ["seatPriceTiers": tooManyTiers])
        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: TestingUtility.createSignedDataFromJsonString(transaction))
        #expect(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT) == verifiedTransaction)

        let renewalInfo = try advancedCommerceItemPayload("resources/models/signedRenewalInfo.json", setting: ["seatRenewalPriceTiers": tooManyTiers])
        let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: TestingUtility.createSignedDataFromJsonString(renewalInfo))
        #expect(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT) == verifiedRenewalInfo)
    }

    @Test func advancedCommerceOfferOrDescriptorsOutsideTheRequestLimitsIsInvalidInTransaction() async throws {
        for (object, key, value) in Self.advancedCommerceValuesOutsideTheLimits {
            let signedTransaction = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedTransaction.json", setting: [key: value], in: object))

            let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

            #expect(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT) == verifiedTransaction)
        }
    }

    @Test func advancedCommerceOfferOrDescriptorsOutsideTheRequestLimitsIsInvalidInRenewalInfo() async throws {
        for (object, key, value) in Self.advancedCommerceValuesOutsideTheLimits {
            let signedRenewalInfo = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedRenewalInfo.json", setting: [key: value], in: object))

            let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: signedRenewalInfo)

            #expect(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT) == verifiedRenewalInfo)
        }
    }

    @Test func advancedCommerceOfferAndDescriptorsAtTheRequestLimitsDecodeInTransaction() async throws {
        for periodCount: Int32 in [1, 12] {
            let payload = try advancedCommercePayloadAtTheLimits("resources/models/signedTransaction.json", periodCount: periodCount)

            let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: TestingUtility.createSignedDataFromJsonString(payload))

            guard case .valid(let transaction) = verifiedTransaction else {
                Issue.record()
                return
            }
            let info = transaction.advancedCommerceInfo!
            #expect(String(repeating: "A", count: 30) == info.descriptors!.displayName)
            #expect(String(repeating: "A", count: 45) == info.descriptors!.description)
            #expect(periodCount == info.items![0].offer!.periodCount)
            TestingUtility.confirmCodableInternallyConsistent(transaction)
        }
    }

    @Test func advancedCommerceOfferAndDescriptorsAtTheRequestLimitsDecodeInRenewalInfo() async throws {
        for periodCount: Int32 in [1, 12] {
            let payload = try advancedCommercePayloadAtTheLimits("resources/models/signedRenewalInfo.json", periodCount: periodCount)

            let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: TestingUtility.createSignedDataFromJsonString(payload))

            guard case .valid(let renewalInfo) = verifiedRenewalInfo else {
                Issue.record()
                return
            }
            let info = renewalInfo.advancedCommerceInfo!
            #expect(String(repeating: "A", count: 30) == info.descriptors!.displayName)
            #expect(String(repeating: "A", count: 45) == info.descriptors!.description)
            #expect(periodCount == info.items![0].offer!.periodCount)
            TestingUtility.confirmCodableInternallyConsistent(renewalInfo)
        }
    }

    private static let advancedCommerceValuesOutsideTheLimits: [(String, String, any Sendable)] = [
        ("offer", "periodCount", 13), ("offer", "periodCount", 0),
        ("descriptors", "displayName", String(repeating: "A", count: 31)), ("descriptors", "description", String(repeating: "A", count: 46))]

    private func advancedCommercePayloadAtTheLimits(_ path: String, periodCount: Int32) throws -> String {
        let withOffer = try advancedCommercePayload(path, setting: ["periodCount": Int(periodCount)], in: "offer")
        let payload = try JSONSerialization.jsonObject(with: Data(withOffer.utf8)) as! [String: Any]
        return try advancedCommercePayload(payload, setting: ["displayName": String(repeating: "A", count: 30), "description": String(repeating: "A", count: 45)], in: "descriptors")
    }

    private static let advancedCommerceRequiredKeys = [("descriptors", "displayName"), ("descriptors", "description"),
                                                       ("offer", "price"), ("offer", "period"), ("offer", "periodCount")]

    private func advancedCommercePayload(_ path: String, removing key: String, from object: String) throws -> String {
        return try advancedCommercePayload(TestingUtility.readJsonObject(path), setting: [key: nil], in: object)
    }

    private func advancedCommercePayload(_ path: String, setting values: [String: Any?], in object: String) throws -> String {
        return try advancedCommercePayload(TestingUtility.readJsonObject(path), setting: values, in: object)
    }

    private func advancedCommercePayload(_ payload: [String: Any], setting values: [String: Any?], in object: String) throws -> String {
        var payload = payload
        var advancedCommerceInfo = payload["advancedCommerceInfo"] as! [String: Any]
        func apply(_ target: inout [String: Any]) {
            for (key, value) in values {
                target[key] = value
            }
        }
        if object == "descriptors" {
            var descriptors = advancedCommerceInfo["descriptors"] as! [String: Any]
            apply(&descriptors)
            advancedCommerceInfo["descriptors"] = descriptors
        } else {
            var items = advancedCommerceInfo["items"] as! [[String: Any]]
            var offer = items[0]["offer"] as! [String: Any]
            apply(&offer)
            items[0]["offer"] = offer
            advancedCommerceInfo["items"] = items
        }
        payload["advancedCommerceInfo"] = advancedCommerceInfo
        return String(decoding: try JSONSerialization.data(withJSONObject: payload), as: UTF8.self)
    }

    @Test func renewalInfoDecoding() async throws {
        let signedRenewalInfo = TestingUtility.createSignedDataFromJson("resources/models/signedRenewalInfo.json")

        let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: signedRenewalInfo)
        
        guard case .valid(let renewalInfo) = verifiedRenewalInfo else {
            Issue.record()
            return
        }

        #expect(ExpirationIntent.customerCancelled == renewalInfo.expirationIntent)
        #expect(1 == renewalInfo.rawExpirationIntent)
        #expect("12345" == renewalInfo.originalTransactionId)
        #expect("com.example.product.2" == renewalInfo.autoRenewProductId)
        #expect("com.example.product" == renewalInfo.productId)
        #expect(AutoRenewStatus.on == renewalInfo.autoRenewStatus)
        #expect(1 == renewalInfo.rawAutoRenewStatus)
        #expect(true == renewalInfo.isInBillingRetryPeriod)
        #expect(PriceIncreaseStatus.customerHasNotResponded == renewalInfo.priceIncreaseStatus)
        #expect(0 == renewalInfo.rawPriceIncreaseStatus)
        #expect(Date(timeIntervalSince1970: 1698148900) == renewalInfo.gracePeriodExpiresDate)
        #expect(OfferType.promotionalOffer == renewalInfo.offerType)
        #expect(2 == renewalInfo.rawOfferType)
        #expect("abc.123" == renewalInfo.offerIdentifier)
        #expect(Date(timeIntervalSince1970: 1698148800) == renewalInfo.signedDate)
        #expect(AppStoreEnvironment.localTesting == renewalInfo.environment)
        #expect("LocalTesting" == renewalInfo.rawEnvironment)
        #expect(Date(timeIntervalSince1970: 1698148800) == renewalInfo.recentSubscriptionStartDate)
        #expect(Date(timeIntervalSince1970: 1698148850) == renewalInfo.renewalDate)
        #expect(9990 == renewalInfo.renewalPrice)
        #expect("USD" == renewalInfo.currency)
        #expect(OfferDiscountType.payAsYouGo == renewalInfo.offerDiscountType)
        #expect("PAY_AS_YOU_GO" == renewalInfo.rawOfferDiscountType)
        #expect(["eligible1", "eligible2"] == renewalInfo.eligibleWinBackOfferIds)
        #expect(UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138") == renewalInfo.appAccountToken)
        #expect("71134" == renewalInfo.appTransactionId)
        #expect("P1Y" == renewalInfo.offerPeriod)
        #expect(renewalInfo.advancedCommerceInfo != nil)
        let acInfo = renewalInfo.advancedCommerceInfo!
        #expect("token-abc-123" == acInfo.consistencyToken)
        #expect(acInfo.descriptors != nil)
        #expect("Premium Plan" == acInfo.descriptors!.description)
        #expect("Premium" == acInfo.descriptors!.displayName)
        #expect(AdvancedCommercePeriod.p1M == acInfo.period)
        #expect("P1M" == acInfo.rawPeriod)
        #expect("ref-12345" == acInfo.requestReferenceId)
        #expect("TAX_CODE_1" == acInfo.taxCode)
        #expect(acInfo.items != nil)
        #expect(1 == acInfo.items!.count)
        let item = acInfo.items![0]
        #expect("com.example.sku.premium" == item.sku)
        #expect("Premium feature" == item.description)
        #expect("Premium Feature" == item.displayName)
        #expect(item.offer != nil)
        #expect(AdvancedCommerceOfferPeriod.p2W == item.offer!.period)
        #expect("P2W" == item.offer!.rawPeriod)
        #expect(2 == item.offer!.periodCount)
        #expect(2990 == item.offer!.price)
        #expect(AdvancedCommerceOfferReason.winBack == item.offer!.reason)
        #expect("WIN_BACK" == item.offer!.rawReason)
        #expect(9990 == item.price)
        #expect(item.priceIncreaseInfo != nil)
        #expect(["com.example.sku.1", "com.example.sku.2"] == item.priceIncreaseInfo!.dependentSKUs)
        #expect(12990 == item.priceIncreaseInfo!.price)
        #expect(AdvancedCommercePriceIncreaseInfoStatus.pending == item.priceIncreaseInfo!.status)
        #expect("PENDING" == item.priceIncreaseInfo!.rawStatus)
        #expect(renewalInfo.commitmentInfo != nil)
        let commitment = renewalInfo.commitmentInfo!
        #expect("com.example.product.commitment" == commitment.commitmentAutoRenewProductId)
        #expect(AutoRenewStatus.on == commitment.commitmentAutoRenewStatus)
        #expect(1 == commitment.rawCommitmentAutoRenewStatus)
        #expect(RenewalBillingPlanType.monthly == commitment.commitmentRenewalBillingPlanType)
        #expect("MONTHLY" == commitment.rawCommitmentRenewalBillingPlanType)
        #expect(Date(timeIntervalSince1970: 1698149500) == commitment.commitmentRenewalDate)
        #expect(9990 == commitment.commitmentRenewalPrice)
        #expect(RenewalBillingPlanType.monthly == renewalInfo.renewalBillingPlanType)
        #expect(6 == renewalInfo.renewalQuantity)
        #expect(renewalInfo.multiSeatInfo != nil)
        #expect([MultiSeatPriceTier(price: 4490, quantity: 6)] == renewalInfo.multiSeatInfo!.renewalPriceTiers)
        #expect("MONTHLY" == renewalInfo.rawRenewalBillingPlanType)
        TestingUtility.confirmCodableInternallyConsistent(renewalInfo)
    }
    
    @Test func appTransactionDecoding() async throws {
        let signedAppTransaction = TestingUtility.createSignedDataFromJson("resources/models/appTransaction.json")

        let verifiedAppTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeAppTransaction(signedAppTransaction: signedAppTransaction)
    
        guard case .valid(let appTransaction) = verifiedAppTransaction else {
            Issue.record()
            return
        }

        #expect(AppStoreEnvironment.localTesting == appTransaction.receiptType)
        #expect("LocalTesting" == appTransaction.rawReceiptType)
        #expect(531412 == appTransaction.appAppleId)
        #expect("com.example" == appTransaction.bundleId)
        #expect("1.2.3" == appTransaction.applicationVersion)
        #expect(512 == appTransaction.versionExternalIdentifier)
        #expect(Date(timeIntervalSince1970: 1698148900) == appTransaction.receiptCreationDate)
        #expect(Date(timeIntervalSince1970: 1698148800) == appTransaction.originalPurchaseDate)
        #expect("1.1.2" == appTransaction.originalApplicationVersion)
        #expect("device_verification_value" == appTransaction.deviceVerification)
        #expect(UUID(uuidString: "48ccfa42-7431-4f22-9908-7e88983e105a") == appTransaction.deviceVerificationNonce)
        #expect(Date(timeIntervalSince1970: 1698148700) == appTransaction.preorderDate)
        #expect("71134" == appTransaction.appTransactionId)
        #expect(PurchasePlatform.iOS == appTransaction.originalPlatform)
        #expect("iOS" == appTransaction.rawOriginalPlatform)
        #expect(StoreType.consumer == appTransaction.storeType)
        #expect("CONSUMER" == appTransaction.rawStoreType)
        TestingUtility.confirmCodableInternallyConsistent(appTransaction)
    }

    @Test func realtimeRequestDecoding() async throws {
        let signedRealtimeRequest = TestingUtility.createSignedDataFromJson("resources/models/decodedRealtimeRequest.json")

        let verifiedRequest = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRealtimeRequest(signedPayload: signedRealtimeRequest)

        guard case .valid(let request) = verifiedRequest else {
            Issue.record()
            return
        }

        #expect("99371282" == request.originalTransactionId)
        #expect(531412 == request.appAppleId)
        #expect("com.example.product" == request.productId)
        #expect("en-US" == request.userLocale)
        #expect(UUID(uuidString: "3db5c98d-8acf-4e29-831e-8e1f82f9f6e9") == request.requestIdentifier)
        #expect(AppStoreEnvironment.localTesting == request.environment)
        #expect("LocalTesting" == request.rawEnvironment)
        #expect(Date(timeIntervalSince1970: 1698148900) == request.signedDate)
        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func rescindConsentNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedRescindConsentNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)

        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.rescindConsent == notification.notificationType)
        #expect("RESCIND_CONSENT" == notification.rawNotificationType)
        #expect(notification.subtype == nil)
        #expect(notification.rawSubtype == nil)
        #expect("002e14d5-51f5-4503-b5a8-c3a1af68eb20" == notification.notificationUUID)
        #expect("2.0" == notification.version)
        #expect(Date(timeIntervalSince1970: 1698148900) == notification.signedDate)
        #expect(notification.data == nil)
        #expect(notification.summary == nil)
        #expect(notification.externalPurchaseToken == nil)
        #expect(notification.appData != nil)
        #expect(AppStoreEnvironment.localTesting == notification.appData!.environment)
        #expect("LocalTesting" == notification.appData!.rawEnvironment)
        #expect(41234 == notification.appData!.appAppleId)
        #expect("com.example" == notification.appData!.bundleId)
        #expect("signed_app_transaction_info_value" == notification.appData!.signedAppTransactionInfo)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    @Test func unclaimSeatsNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedUnclaimSeatsNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)

        guard case .valid(let notification) = verifiedNotification else {
            Issue.record()
            return
        }

        #expect(NotificationTypeV2.unclaimSeats == notification.notificationType)
        #expect("UNCLAIM_SEATS" == notification.rawNotificationType)
        #expect(notification.subtype == nil)
        #expect("002e14d5-51f5-4503-b5a8-c3a1af68eb20" == notification.notificationUUID)
        #expect("2.0" == notification.version)
        #expect(Date(timeIntervalSince1970: 1698148900) == notification.signedDate)
        #expect(notification.data == nil)
        #expect(notification.appData == nil)
        #expect(notification.unclaimInfo != nil)
        #expect(41234 == notification.unclaimInfo!.appAppleId)
        #expect("com.example" == notification.unclaimInfo!.bundleId)
        #expect(AppStoreEnvironment.localTesting == notification.unclaimInfo!.environment)
        #expect("LocalTesting" == notification.unclaimInfo!.rawEnvironment)
        #expect("12345" == notification.unclaimInfo!.originalTransactionId)
        #expect([UUID(uuidString: "8b2c4c4b-3a6f-4e1b-9d8e-6f0a1b2c3d4e")!, UUID(uuidString: "1f0e2d3c-4b5a-4968-8776-655443322110")!] == notification.unclaimInfo!.unclaimSeatIds)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    @Test func appData() throws {
        let json = TestingUtility.readFile("resources/models/appData.json")
        let jsonDecoder = getJsonDecoder()

        let appData = try jsonDecoder.decode(AppData.self, from: json.data(using: .utf8)!)

        #expect(987654321 == appData.appAppleId)
        #expect("com.example" == appData.bundleId)
        #expect(AppStoreEnvironment.sandbox == appData.environment)
        #expect("Sandbox" == appData.rawEnvironment)
        #expect("signed-app-transaction-info" == appData.signedAppTransactionInfo)
    }

    @Test func initializersSetStoreTypeAndPreviousOriginalTransactionId() throws {
        let appTransaction = AppTransaction(receiptType: .sandbox, storeType: .consumer)
        #expect(StoreType.consumer == appTransaction.storeType)
        #expect("CONSUMER" == appTransaction.rawStoreType)
        #expect("CONSUMER" == AppTransaction(rawReceiptType: "Sandbox", rawStoreType: "CONSUMER").rawStoreType)

        let transaction = try JWSTransactionDecodedPayload(previousOriginalTransactionId: "11111", type: .consumable)
        #expect("11111" == transaction.previousOriginalTransactionId)
        #expect(try "11111" == JWSTransactionDecodedPayload(previousOriginalTransactionId: "11111", rawType: "Consumable").previousOriginalTransactionId)
    }

    // Xcode-generated dates are not well formed, therefore we only compare to ms precision
    private func compareXcodeDates(_ first: Date, _ second: Date?) {
        #expect(floor((first.timeIntervalSince1970 * 1000)) == floor(((second?.timeIntervalSince1970 ?? 0.0) * 1000)))
    }
}

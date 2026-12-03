// Copyright (c) 2023 Apple Inc. Licensed under MIT License.

import XCTest
@testable import AppStoreServerLibrary

final class SignedModelTests: XCTestCase {
    
    public func testNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)
        
        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.subscribed, notification.notificationType)
        XCTAssertEqual("SUBSCRIBED", notification.rawNotificationType)
        XCTAssertEqual(Subtype.initialBuy, notification.subtype)
        XCTAssertEqual("INITIAL_BUY", notification.rawSubtype)
        XCTAssertEqual("002e14d5-51f5-4503-b5a8-c3a1af68eb20", notification.notificationUUID)
        XCTAssertEqual("2.0", notification.version)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), notification.signedDate)
        XCTAssertNotNil(notification.data)
        XCTAssertNil(notification.summary)
        XCTAssertNil(notification.externalPurchaseToken)
        XCTAssertEqual(AppStoreEnvironment.localTesting, notification.data!.environment)
        XCTAssertEqual("LocalTesting", notification.data!.rawEnvironment)
        XCTAssertEqual(41234, notification.data!.appAppleId)
        XCTAssertEqual("com.example", notification.data!.bundleId)
        XCTAssertEqual("1.2.3", notification.data!.bundleVersion)
        XCTAssertEqual("signed_transaction_info_value", notification.data!.signedTransactionInfo)
        XCTAssertEqual("signed_renewal_info_value", notification.data!.signedRenewalInfo)
        XCTAssertEqual(Status.active, notification.data!.status)
        XCTAssertEqual(1, notification.data!.rawStatus)
        XCTAssertNil(notification.data!.consumptionRequestReason)
        XCTAssertNil(notification.data!.rawConsumptionRequestReason)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    public func testConsumptionRequestNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedConsumptionRequestNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)
        
        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.consumptionRequest, notification.notificationType)
        XCTAssertEqual("CONSUMPTION_REQUEST", notification.rawNotificationType)
        XCTAssertNil(notification.subtype)
        XCTAssertNil(notification.rawSubtype)
        XCTAssertEqual("002e14d5-51f5-4503-b5a8-c3a1af68eb20", notification.notificationUUID)
        XCTAssertEqual("2.0", notification.version)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), notification.signedDate)
        XCTAssertNotNil(notification.data)
        XCTAssertNil(notification.summary)
        XCTAssertNil(notification.externalPurchaseToken)
        XCTAssertEqual(AppStoreEnvironment.localTesting, notification.data!.environment)
        XCTAssertEqual("LocalTesting", notification.data!.rawEnvironment)
        XCTAssertEqual(41234, notification.data!.appAppleId)
        XCTAssertEqual("com.example", notification.data!.bundleId)
        XCTAssertEqual("1.2.3", notification.data!.bundleVersion)
        XCTAssertEqual("signed_transaction_info_value", notification.data!.signedTransactionInfo)
        XCTAssertEqual("signed_renewal_info_value", notification.data!.signedRenewalInfo)
        XCTAssertEqual(Status.active, notification.data!.status)
        XCTAssertEqual(1, notification.data!.rawStatus)
        XCTAssertEqual(ConsumptionRequestReason.unintendedPurchase, notification.data!.consumptionRequestReason)
        XCTAssertEqual("UNINTENDED_PURCHASE", notification.data!.rawConsumptionRequestReason)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    public func testSummaryNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedSummaryNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)
        
        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.renewalExtension, notification.notificationType)
        XCTAssertEqual("RENEWAL_EXTENSION", notification.rawNotificationType)
        XCTAssertEqual(Subtype.summary, notification.subtype)
        XCTAssertEqual("SUMMARY", notification.rawSubtype)
        XCTAssertEqual("002e14d5-51f5-4503-b5a8-c3a1af68eb20", notification.notificationUUID)
        XCTAssertEqual("2.0", notification.version)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), notification.signedDate)
        XCTAssertNil(notification.data)
        XCTAssertNotNil(notification.summary)
        XCTAssertNil(notification.externalPurchaseToken)
        XCTAssertEqual(AppStoreEnvironment.localTesting, notification.summary!.environment)
        XCTAssertEqual("LocalTesting", notification.summary!.rawEnvironment)
        XCTAssertEqual(41234, notification.summary!.appAppleId)
        XCTAssertEqual("com.example", notification.summary!.bundleId)
        XCTAssertEqual("com.example.product", notification.summary!.productId)
        XCTAssertEqual(UUID(uuidString: "efb27071-45a4-4aca-9854-2a1e9146f265"), notification.summary!.requestIdentifier)
        XCTAssertEqual(["CAN", "USA", "MEX"], notification.summary!.storefrontCountryCodes)
        XCTAssertEqual(5, notification.summary!.succeededCount)
        XCTAssertEqual(2, notification.summary!.failedCount)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }
    
    public func testExternalPurchaseTokenNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedExternalPurchaseTokenNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { bundleId, appAppleId, environment in
            XCTAssertEqual("com.example", bundleId)
            XCTAssertEqual(55555, appAppleId)
            XCTAssertEqual(.production, environment)
            return nil
        }
        
        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.externalPurchaseToken, notification.notificationType)
        XCTAssertEqual("EXTERNAL_PURCHASE_TOKEN", notification.rawNotificationType)
        XCTAssertEqual(Subtype.unreported, notification.subtype)
        XCTAssertEqual("UNREPORTED", notification.rawSubtype)
        XCTAssertEqual("002e14d5-51f5-4503-b5a8-c3a1af68eb20", notification.notificationUUID)
        XCTAssertEqual("2.0", notification.version)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), notification.signedDate)
        XCTAssertNil(notification.data)
        XCTAssertNil(notification.summary)
        XCTAssertNotNil(notification.externalPurchaseToken)
        XCTAssertEqual("b2158121-7af9-49d4-9561-1f588205523e", notification.externalPurchaseToken!.externalPurchaseId)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148950), notification.externalPurchaseToken!.tokenCreationDate)
        XCTAssertEqual(55555, notification.externalPurchaseToken!.appAppleId)
        XCTAssertEqual("com.example", notification.externalPurchaseToken!.bundleId)
        XCTAssertEqual(TokenType.acquisition, notification.externalPurchaseToken!.tokenType)
        XCTAssertEqual("ACQUISITION", notification.externalPurchaseToken!.rawTokenType)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698149000), notification.externalPurchaseToken!.tokenExpirationDate)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }
    
    public func testExternalPurchaseTokenNotificationWithoutRequiredFieldIsInvalid() async throws {
        let payload = TestingUtility.readJsonObject("resources/models/signedExternalPurchaseTokenNotification.json")
        for key in ["externalPurchaseId", "tokenCreationDate", "appAppleId", "bundleId"] {
            var notification = payload
            var externalPurchaseToken = notification["externalPurchaseToken"] as! [String: Any]
            externalPurchaseToken.removeValue(forKey: key)
            notification["externalPurchaseToken"] = externalPurchaseToken
            let signedNotification = TestingUtility.createSignedDataFromJsonString(String(decoding: try JSONSerialization.data(withJSONObject: notification), as: UTF8.self))

            let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { _, _, _ in
                XCTFail()
                return nil
            }
            XCTAssertEqual(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT), verifiedNotification)
        }
    }

    public func testExternalPurchaseTokenSandboxNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedExternalPurchaseTokenSandboxNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { bundleId, appAppleId, environment in
            XCTAssertEqual("com.example", bundleId)
            XCTAssertEqual(55555, appAppleId)
            XCTAssertEqual(.sandbox, environment)
            return nil
        }
        
        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.externalPurchaseToken, notification.notificationType)
        XCTAssertEqual("EXTERNAL_PURCHASE_TOKEN", notification.rawNotificationType)
        XCTAssertEqual(Subtype.unreported, notification.subtype)
        XCTAssertEqual("UNREPORTED", notification.rawSubtype)
        XCTAssertEqual("002e14d5-51f5-4503-b5a8-c3a1af68eb20", notification.notificationUUID)
        XCTAssertEqual("2.0", notification.version)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), notification.signedDate)
        XCTAssertNil(notification.data)
        XCTAssertNil(notification.summary)
        XCTAssertNotNil(notification.externalPurchaseToken)
        XCTAssertEqual("SANDBOX_b2158121-7af9-49d4-9561-1f588205523e", notification.externalPurchaseToken!.externalPurchaseId)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148950), notification.externalPurchaseToken!.tokenCreationDate)
        XCTAssertEqual(55555, notification.externalPurchaseToken!.appAppleId)
        XCTAssertEqual("com.example", notification.externalPurchaseToken!.bundleId)
        XCTAssertEqual(TokenType.acquisition, notification.externalPurchaseToken!.tokenType)
        XCTAssertEqual("ACQUISITION", notification.externalPurchaseToken!.rawTokenType)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698149000), notification.externalPurchaseToken!.tokenExpirationDate)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    public func testExternalPurchaseTokenCoreTechnologyNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedExternalPurchaseTokenCoreTechnologyNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification) { bundleId, appAppleId, environment in
            XCTAssertEqual("com.example", bundleId)
            XCTAssertEqual(55555, appAppleId)
            XCTAssertEqual(.production, environment)
            return nil
        }

        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.externalPurchaseToken, notification.notificationType)
        XCTAssertEqual(Subtype.unreported, notification.subtype)
        XCTAssertNotNil(notification.externalPurchaseToken)
        XCTAssertEqual("b2158121-7af9-49d4-9561-1f588205523e", notification.externalPurchaseToken!.externalPurchaseId)
        XCTAssertEqual(TokenType.coreTechnology, notification.externalPurchaseToken!.tokenType)
        XCTAssertEqual("CORE_TECHNOLOGY", notification.externalPurchaseToken!.rawTokenType)
        XCTAssertNil(notification.externalPurchaseToken!.tokenExpirationDate)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }
    
    public func testTransactionDecoding() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransaction.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual("12345", transaction.originalTransactionId)
        XCTAssertEqual("23456", transaction.transactionId)
        XCTAssertEqual("34343", transaction.webOrderLineItemId)
        XCTAssertEqual("com.example", transaction.bundleId)
        XCTAssertEqual("com.example.product", transaction.productId)
        XCTAssertEqual("55555", transaction.subscriptionGroupIdentifier)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148800), transaction.originalPurchaseDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), transaction.purchaseDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148950), transaction.revocationDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698149000), transaction.expiresDate)
        XCTAssertEqual(1, transaction.quantity)
        XCTAssertEqual(ProductType.autoRenewableSubscription, transaction.type)
        XCTAssertEqual("Auto-Renewable Subscription", transaction.rawType)
        XCTAssertEqual(UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138"), transaction.appAccountToken)
        XCTAssertEqual(InAppOwnershipType.purchased, transaction.inAppOwnershipType)
        XCTAssertEqual("PURCHASED", transaction.rawInAppOwnershipType)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), transaction.signedDate)
        XCTAssertEqual(RevocationReason.refundedDueToIssue, transaction.revocationReason)
        XCTAssertEqual(1, transaction.rawRevocationReason)
        XCTAssertEqual("abc.123", transaction.offerIdentifier)
        XCTAssertEqual(true, transaction.isUpgraded)
        XCTAssertEqual(OfferType.introductoryOffer, transaction.offerType)
        XCTAssertEqual(1, transaction.rawOfferType)
        XCTAssertEqual("USA", transaction.storefront)
        XCTAssertEqual("143441", transaction.storefrontId)
        XCTAssertEqual(TransactionReason.purchase, transaction.transactionReason)
        XCTAssertEqual("PURCHASE", transaction.rawTransactionReason)
        XCTAssertEqual(AppStoreEnvironment.localTesting, transaction.environment)
        XCTAssertEqual("LocalTesting", transaction.rawEnvironment)
        XCTAssertEqual(10990, transaction.price)
        XCTAssertEqual("USD", transaction.currency)
        XCTAssertEqual(OfferDiscountType.payAsYouGo, transaction.offerDiscountType)
        XCTAssertEqual("PAY_AS_YOU_GO", transaction.rawOfferDiscountType)
        XCTAssertEqual("71134", transaction.appTransactionId)
        XCTAssertEqual("P1Y", transaction.offerPeriod)
        XCTAssertNotNil(transaction.advancedCommerceInfo)
        let info = transaction.advancedCommerceInfo!
        XCTAssertNotNil(info.descriptors)
        XCTAssertEqual("Premium Plan", info.descriptors!.description)
        XCTAssertEqual("Premium", info.descriptors!.displayName)
        XCTAssertEqual(1500, info.estimatedTax)
        XCTAssertEqual(AdvancedCommercePeriod.p1M, info.period)
        XCTAssertEqual("P1M", info.rawPeriod)
        XCTAssertEqual("ref-12345", info.requestReferenceId)
        XCTAssertEqual("TAX_CODE_1", info.taxCode)
        XCTAssertEqual(8490, info.taxExclusivePrice)
        XCTAssertEqual("0.15", info.taxRate)
        XCTAssertNotNil(info.items)
        XCTAssertEqual(1, info.items!.count)
        let acItem = info.items![0]
        XCTAssertEqual("com.example.sku.premium", acItem.sku)
        XCTAssertEqual("Premium feature", acItem.description)
        XCTAssertEqual("Premium Feature", acItem.displayName)
        XCTAssertNotNil(acItem.offer)
        XCTAssertEqual(AdvancedCommerceOfferPeriod.p1M, acItem.offer!.period)
        XCTAssertEqual("P1M", acItem.offer!.rawPeriod)
        XCTAssertEqual(3, acItem.offer!.periodCount)
        XCTAssertEqual(4990, acItem.offer!.price)
        XCTAssertEqual(AdvancedCommerceOfferReason.acquisition, acItem.offer!.reason)
        XCTAssertEqual("ACQUISITION", acItem.offer!.rawReason)
        XCTAssertEqual(9990, acItem.price)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698149200), acItem.revocationDate)
        XCTAssertNotNil(acItem.refunds)
        XCTAssertEqual(1, acItem.refunds!.count)
        let refund = acItem.refunds![0]
        XCTAssertEqual(5000, refund.refundAmount)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698149100), refund.refundDate)
        XCTAssertEqual(AdvancedCommerceRefundReason.fulfillmentIssue, refund.refundReason)
        XCTAssertEqual("FULFILLMENT_ISSUE", refund.rawRefundReason)
        XCTAssertEqual(AdvancedCommerceRefundType.prorated, refund.refundType)
        XCTAssertEqual("PRORATED", refund.rawRefundType)
        XCTAssertEqual(BillingPlanType.monthly, transaction.billingPlanType)
        XCTAssertEqual("MONTHLY", transaction.rawBillingPlanType)
        XCTAssertNotNil(transaction.commitmentInfo)
        let txnCommitment = transaction.commitmentInfo!
        XCTAssertEqual(3, txnCommitment.billingPeriodNumber)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698150000), txnCommitment.commitmentExpiresDate)
        XCTAssertEqual(119880, txnCommitment.commitmentPrice)
        XCTAssertEqual(12, txnCommitment.totalBillingPeriods)
        XCTAssertEqual("11111", transaction.previousOriginalTransactionId)
        XCTAssertEqual(AdditionalTransactionReason.seatAddition, transaction.additionalTransactionReason)
        XCTAssertEqual("SEAT_ADDITION", transaction.rawAdditionalTransactionReason)
        XCTAssertNotNil(transaction.multiSeatInfo)
        XCTAssertEqual(InvitationManagement.developer, transaction.multiSeatInfo!.invitationManagement)
        XCTAssertEqual("DEVELOPER", transaction.multiSeatInfo!.rawInvitationManagement)
        XCTAssertEqual([MultiSeatPriceTier(price: 4990, quantity: 5)], transaction.multiSeatInfo!.priceTiers)
        XCTAssertEqual(1, transaction.multiSeatInfo!.revokedSeatQuantity)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    ///The payload of a JWS is always UTF-8 encoded, so decoding it must not depend on the default charset of the platform.
    ///The expected values below are written as escape sequences so that this test does not depend on the encoding
    ///used to compile it either.
    public func testNonAsciiDataDecodingIsIndependentOfTheDefaultCharset() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransactionWithNonAsciiData.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            XCTAssertTrue(false)
            return
        }

        let advancedCommerceInfo = transaction.advancedCommerceInfo!
        XCTAssertEqual("Abonnement Caf\u{00e9} \u{2014} 5,99 \u{20ac} par mois", advancedCommerceInfo.descriptors!.description)
        XCTAssertEqual("Caf\u{00e9} Premium", advancedCommerceInfo.descriptors!.displayName)
        XCTAssertEqual("\u{30d7}\u{30ec}\u{30df}\u{30a2}\u{30e0}\u{6a5f}\u{80fd}", advancedCommerceInfo.items![0].description)
        XCTAssertEqual("\u{30d7}\u{30ec}\u{30df}\u{30a2}\u{30e0}", advancedCommerceInfo.items![0].displayName)
    }

    public func testTransactionWithRevocationDecoding() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransactionWithRevocation.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual("12345", transaction.originalTransactionId)
        XCTAssertEqual("23456", transaction.transactionId)
        XCTAssertEqual("34343", transaction.webOrderLineItemId)
        XCTAssertEqual("com.example", transaction.bundleId)
        XCTAssertEqual("com.example.product", transaction.productId)
        XCTAssertEqual("55555", transaction.subscriptionGroupIdentifier)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148800), transaction.originalPurchaseDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), transaction.purchaseDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148950), transaction.revocationDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698149000), transaction.expiresDate)
        XCTAssertEqual(1, transaction.quantity)
        XCTAssertEqual(ProductType.autoRenewableSubscription, transaction.type)
        XCTAssertEqual("Auto-Renewable Subscription", transaction.rawType)
        XCTAssertEqual(UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138"), transaction.appAccountToken)
        XCTAssertEqual(InAppOwnershipType.purchased, transaction.inAppOwnershipType)
        XCTAssertEqual("PURCHASED", transaction.rawInAppOwnershipType)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), transaction.signedDate)
        XCTAssertEqual(RevocationReason.refundedDueToIssue, transaction.revocationReason)
        XCTAssertEqual(1, transaction.rawRevocationReason)
        XCTAssertEqual("abc.123", transaction.offerIdentifier)
        XCTAssertEqual(true, transaction.isUpgraded)
        XCTAssertEqual(OfferType.introductoryOffer, transaction.offerType)
        XCTAssertEqual(1, transaction.rawOfferType)
        XCTAssertEqual("USA", transaction.storefront)
        XCTAssertEqual("143441", transaction.storefrontId)
        XCTAssertEqual(TransactionReason.purchase, transaction.transactionReason)
        XCTAssertEqual("PURCHASE", transaction.rawTransactionReason)
        XCTAssertEqual(AppStoreEnvironment.localTesting, transaction.environment)
        XCTAssertEqual("LocalTesting", transaction.rawEnvironment)
        XCTAssertEqual(10990, transaction.price)
        XCTAssertEqual("USD", transaction.currency)
        XCTAssertEqual(OfferDiscountType.payAsYouGo, transaction.offerDiscountType)
        XCTAssertEqual("PAY_AS_YOU_GO", transaction.rawOfferDiscountType)
        XCTAssertEqual("71134", transaction.appTransactionId)
        XCTAssertEqual("P1Y", transaction.offerPeriod)
        XCTAssertEqual(RevocationType.refundProrated, transaction.revocationType)
        XCTAssertEqual("REFUND_PRORATED", transaction.rawRevocationType)
        XCTAssertEqual(50000, transaction.revocationPercentage)
        XCTAssertNil(transaction.previousOriginalTransactionId)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    public func testTransactionWithAssignmentRevocationDecoding() async throws {
        let signedTransaction = TestingUtility.createSignedDataFromJson("resources/models/signedTransactionWithAssignmentRevocation.json")

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

        guard case .valid(let transaction) = verifiedTransaction else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual("12345", transaction.originalTransactionId)
        XCTAssertEqual("23456", transaction.transactionId)
        XCTAssertEqual(5, transaction.quantity)
        XCTAssertEqual(InAppOwnershipType.assigned, transaction.inAppOwnershipType)
        XCTAssertEqual("ASSIGNED", transaction.rawInAppOwnershipType)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148950), transaction.revocationDate)
        XCTAssertEqual(RevocationType.assignmentRevoke, transaction.revocationType)
        XCTAssertEqual("ASSIGNMENT_REVOKE", transaction.rawRevocationType)
        XCTAssertNil(transaction.revocationReason)
        XCTAssertNil(transaction.revocationPercentage)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    public func testAdvancedCommerceOfferOrDescriptorsWithoutAFieldIsInvalidInTransaction() async throws {
        for (object, key) in Self.advancedCommerceRequiredKeys {
            let signedTransaction = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedTransaction.json", removing: key, from: object))

            let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

            XCTAssertEqual(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT), verifiedTransaction)
        }
    }

    public func testAdvancedCommerceOfferOrDescriptorsWithoutAFieldIsInvalidInRenewalInfo() async throws {
        for (object, key) in Self.advancedCommerceRequiredKeys {
            let signedRenewalInfo = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedRenewalInfo.json", removing: key, from: object))

            let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: signedRenewalInfo)

            XCTAssertEqual(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT), verifiedRenewalInfo)
        }
    }

    public func testAdvancedCommerceTransactionWithoutDescriptorsAndOfferDecodes() async throws {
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
            XCTFail()
            return
        }
        let info = transaction.advancedCommerceInfo!
        XCTAssertNil(info.descriptors)
        XCTAssertNil(info.items![0].offer)
        XCTAssertEqual("com.example.sku.premium", info.items![0].sku)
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

    private func assertAdvancedCommerceBundleItemAndPartners(_ bundleItem: AdvancedCommerceBundleItem?, _ partners: [AdvancedCommercePartner]?, file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertEqual(try AdvancedCommerceBundleItem(sku: "com.example.sku.news", description: "Daily news", displayName: "News", price: 4990, appAppleId: 1234567890, appleProductId: "com.example.news", previousTransactionId: "2000000000000001", taxCode: "C003-00-1"), bundleItem, file: file, line: line)
        XCTAssertEqual([AdvancedCommercePartner(id: "partner-1", name: "Partner One")], partners, file: file, line: line)
    }

    public func testAdvancedCommerceTransactionBundleItemPartnersSeatPriceTiersAndRevokedSeatQuantityDecode() async throws {
        let payload = try advancedCommerceItemPayload("resources/models/signedTransaction.json", setting: [
            "bundleItem": Self.advancedCommerceBundleItem, "partners": Self.advancedCommercePartners, "seatPriceTiers": Self.advancedCommerceSeatPriceTiers,
        ], refund: ["revokedSeatQuantity": 2])

        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: TestingUtility.createSignedDataFromJsonString(payload))

        guard case .valid(let transaction) = verifiedTransaction else {
            XCTFail()
            return
        }
        let item = transaction.advancedCommerceInfo!.items![0]
        assertAdvancedCommerceBundleItemAndPartners(item.bundleItem, item.partners)
        XCTAssertEqual([try AdvancedCommerceSeatPriceTier(price: 9990, maximumSeatQuantity: 5), try AdvancedCommerceSeatPriceTier(price: 7990)], item.seatPriceTiers)
        XCTAssertEqual(2, item.refunds![0].revokedSeatQuantity)
        TestingUtility.confirmCodableInternallyConsistent(transaction)
    }

    public func testAdvancedCommerceRenewalInfoBundleItemPartnersAndSeatRenewalPriceTiersDecode() async throws {
        let payload = try advancedCommerceItemPayload("resources/models/signedRenewalInfo.json", setting: [
            "bundleItem": Self.advancedCommerceBundleItem, "partners": Self.advancedCommercePartners, "seatRenewalPriceTiers": Self.advancedCommerceSeatPriceTiers,
        ])

        let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: TestingUtility.createSignedDataFromJsonString(payload))

        guard case .valid(let renewalInfo) = verifiedRenewalInfo else {
            XCTFail()
            return
        }
        let item = renewalInfo.advancedCommerceInfo!.items![0]
        assertAdvancedCommerceBundleItemAndPartners(item.bundleItem, item.partners)
        XCTAssertEqual([try AdvancedCommerceSeatPriceTier(price: 9990, maximumSeatQuantity: 5), try AdvancedCommerceSeatPriceTier(price: 7990)], item.seatRenewalPriceTiers)
        TestingUtility.confirmCodableInternallyConsistent(renewalInfo)
    }

    public func testAdvancedCommerceSeatPriceTiersOutsideTheLimitsAreInvalid() async throws {
        let tooManyTiers = Array(repeating: ["price": 7990], count: 6)
        let transaction = try advancedCommerceItemPayload("resources/models/signedTransaction.json", setting: ["seatPriceTiers": tooManyTiers])
        let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: TestingUtility.createSignedDataFromJsonString(transaction))
        XCTAssertEqual(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT), verifiedTransaction)

        let renewalInfo = try advancedCommerceItemPayload("resources/models/signedRenewalInfo.json", setting: ["seatRenewalPriceTiers": tooManyTiers])
        let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: TestingUtility.createSignedDataFromJsonString(renewalInfo))
        XCTAssertEqual(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT), verifiedRenewalInfo)
    }

    public func testAdvancedCommerceOfferOrDescriptorsOutsideTheRequestLimitsIsInvalidInTransaction() async throws {
        for (object, key, value) in Self.advancedCommerceValuesOutsideTheLimits {
            let signedTransaction = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedTransaction.json", setting: [key: value], in: object))

            let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: signedTransaction)

            XCTAssertEqual(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT), verifiedTransaction)
        }
    }

    public func testAdvancedCommerceOfferOrDescriptorsOutsideTheRequestLimitsIsInvalidInRenewalInfo() async throws {
        for (object, key, value) in Self.advancedCommerceValuesOutsideTheLimits {
            let signedRenewalInfo = TestingUtility.createSignedDataFromJsonString(try advancedCommercePayload("resources/models/signedRenewalInfo.json", setting: [key: value], in: object))

            let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: signedRenewalInfo)

            XCTAssertEqual(VerificationResult.invalid(VerificationError.INVALID_JWT_FORMAT), verifiedRenewalInfo)
        }
    }

    public func testAdvancedCommerceOfferAndDescriptorsAtTheRequestLimitsDecodeInTransaction() async throws {
        for periodCount: Int32 in [1, 12] {
            let payload = try advancedCommercePayloadAtTheLimits("resources/models/signedTransaction.json", periodCount: periodCount)

            let verifiedTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeTransaction(signedTransaction: TestingUtility.createSignedDataFromJsonString(payload))

            guard case .valid(let transaction) = verifiedTransaction else {
                XCTFail()
                return
            }
            let info = transaction.advancedCommerceInfo!
            XCTAssertEqual(String(repeating: "A", count: 30), info.descriptors!.displayName)
            XCTAssertEqual(String(repeating: "A", count: 45), info.descriptors!.description)
            XCTAssertEqual(periodCount, info.items![0].offer!.periodCount)
            TestingUtility.confirmCodableInternallyConsistent(transaction)
        }
    }

    public func testAdvancedCommerceOfferAndDescriptorsAtTheRequestLimitsDecodeInRenewalInfo() async throws {
        for periodCount: Int32 in [1, 12] {
            let payload = try advancedCommercePayloadAtTheLimits("resources/models/signedRenewalInfo.json", periodCount: periodCount)

            let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: TestingUtility.createSignedDataFromJsonString(payload))

            guard case .valid(let renewalInfo) = verifiedRenewalInfo else {
                XCTFail()
                return
            }
            let info = renewalInfo.advancedCommerceInfo!
            XCTAssertEqual(String(repeating: "A", count: 30), info.descriptors!.displayName)
            XCTAssertEqual(String(repeating: "A", count: 45), info.descriptors!.description)
            XCTAssertEqual(periodCount, info.items![0].offer!.periodCount)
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

    public func testRenewalInfoDecoding() async throws {
        let signedRenewalInfo = TestingUtility.createSignedDataFromJson("resources/models/signedRenewalInfo.json")

        let verifiedRenewalInfo = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRenewalInfo(signedRenewalInfo: signedRenewalInfo)
        
        guard case .valid(let renewalInfo) = verifiedRenewalInfo else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(ExpirationIntent.customerCancelled, renewalInfo.expirationIntent)
        XCTAssertEqual(1, renewalInfo.rawExpirationIntent)
        XCTAssertEqual("12345", renewalInfo.originalTransactionId)
        XCTAssertEqual("com.example.product.2", renewalInfo.autoRenewProductId)
        XCTAssertEqual("com.example.product", renewalInfo.productId)
        XCTAssertEqual(AutoRenewStatus.on, renewalInfo.autoRenewStatus)
        XCTAssertEqual(1, renewalInfo.rawAutoRenewStatus)
        XCTAssertEqual(true, renewalInfo.isInBillingRetryPeriod)
        XCTAssertEqual(PriceIncreaseStatus.customerHasNotResponded, renewalInfo.priceIncreaseStatus)
        XCTAssertEqual(0, renewalInfo.rawPriceIncreaseStatus)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), renewalInfo.gracePeriodExpiresDate)
        XCTAssertEqual(OfferType.promotionalOffer, renewalInfo.offerType)
        XCTAssertEqual(2, renewalInfo.rawOfferType)
        XCTAssertEqual("abc.123", renewalInfo.offerIdentifier)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148800), renewalInfo.signedDate)
        XCTAssertEqual(AppStoreEnvironment.localTesting, renewalInfo.environment)
        XCTAssertEqual("LocalTesting", renewalInfo.rawEnvironment)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148800), renewalInfo.recentSubscriptionStartDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148850), renewalInfo.renewalDate)
        XCTAssertEqual(9990, renewalInfo.renewalPrice)
        XCTAssertEqual("USD", renewalInfo.currency)
        XCTAssertEqual(OfferDiscountType.payAsYouGo, renewalInfo.offerDiscountType)
        XCTAssertEqual("PAY_AS_YOU_GO", renewalInfo.rawOfferDiscountType)
        XCTAssertEqual(["eligible1", "eligible2"], renewalInfo.eligibleWinBackOfferIds)
        XCTAssertEqual(UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138"), renewalInfo.appAccountToken)
        XCTAssertEqual("71134", renewalInfo.appTransactionId)
        XCTAssertEqual("P1Y", renewalInfo.offerPeriod)
        XCTAssertNotNil(renewalInfo.advancedCommerceInfo)
        let acInfo = renewalInfo.advancedCommerceInfo!
        XCTAssertEqual("token-abc-123", acInfo.consistencyToken)
        XCTAssertNotNil(acInfo.descriptors)
        XCTAssertEqual("Premium Plan", acInfo.descriptors!.description)
        XCTAssertEqual("Premium", acInfo.descriptors!.displayName)
        XCTAssertEqual(AdvancedCommercePeriod.p1M, acInfo.period)
        XCTAssertEqual("P1M", acInfo.rawPeriod)
        XCTAssertEqual("ref-12345", acInfo.requestReferenceId)
        XCTAssertEqual("TAX_CODE_1", acInfo.taxCode)
        XCTAssertNotNil(acInfo.items)
        XCTAssertEqual(1, acInfo.items!.count)
        let item = acInfo.items![0]
        XCTAssertEqual("com.example.sku.premium", item.sku)
        XCTAssertEqual("Premium feature", item.description)
        XCTAssertEqual("Premium Feature", item.displayName)
        XCTAssertNotNil(item.offer)
        XCTAssertEqual(AdvancedCommerceOfferPeriod.p2W, item.offer!.period)
        XCTAssertEqual("P2W", item.offer!.rawPeriod)
        XCTAssertEqual(2, item.offer!.periodCount)
        XCTAssertEqual(2990, item.offer!.price)
        XCTAssertEqual(AdvancedCommerceOfferReason.winBack, item.offer!.reason)
        XCTAssertEqual("WIN_BACK", item.offer!.rawReason)
        XCTAssertEqual(9990, item.price)
        XCTAssertNotNil(item.priceIncreaseInfo)
        XCTAssertEqual(["com.example.sku.1", "com.example.sku.2"], item.priceIncreaseInfo!.dependentSKUs)
        XCTAssertEqual(12990, item.priceIncreaseInfo!.price)
        XCTAssertEqual(AdvancedCommercePriceIncreaseInfoStatus.pending, item.priceIncreaseInfo!.status)
        XCTAssertEqual("PENDING", item.priceIncreaseInfo!.rawStatus)
        XCTAssertNotNil(renewalInfo.commitmentInfo)
        let commitment = renewalInfo.commitmentInfo!
        XCTAssertEqual("com.example.product.commitment", commitment.commitmentAutoRenewProductId)
        XCTAssertEqual(AutoRenewStatus.on, commitment.commitmentAutoRenewStatus)
        XCTAssertEqual(1, commitment.rawCommitmentAutoRenewStatus)
        XCTAssertEqual(RenewalBillingPlanType.monthly, commitment.commitmentRenewalBillingPlanType)
        XCTAssertEqual("MONTHLY", commitment.rawCommitmentRenewalBillingPlanType)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698149500), commitment.commitmentRenewalDate)
        XCTAssertEqual(9990, commitment.commitmentRenewalPrice)
        XCTAssertEqual(RenewalBillingPlanType.monthly, renewalInfo.renewalBillingPlanType)
        XCTAssertEqual(6, renewalInfo.renewalQuantity)
        XCTAssertNotNil(renewalInfo.multiSeatInfo)
        XCTAssertEqual([MultiSeatPriceTier(price: 4490, quantity: 6)], renewalInfo.multiSeatInfo!.renewalPriceTiers)
        XCTAssertEqual("MONTHLY", renewalInfo.rawRenewalBillingPlanType)
        TestingUtility.confirmCodableInternallyConsistent(renewalInfo)
    }
    
    public func testAppTransactionDecoding() async throws {
        let signedAppTransaction = TestingUtility.createSignedDataFromJson("resources/models/appTransaction.json")

        let verifiedAppTransaction = await TestingUtility.getSignedDataVerifier().verifyAndDecodeAppTransaction(signedAppTransaction: signedAppTransaction)
    
        guard case .valid(let appTransaction) = verifiedAppTransaction else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(AppStoreEnvironment.localTesting, appTransaction.receiptType)
        XCTAssertEqual("LocalTesting", appTransaction.rawReceiptType)
        XCTAssertEqual(531412, appTransaction.appAppleId)
        XCTAssertEqual("com.example", appTransaction.bundleId)
        XCTAssertEqual("1.2.3", appTransaction.applicationVersion)
        XCTAssertEqual(512, appTransaction.versionExternalIdentifier)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), appTransaction.receiptCreationDate)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148800), appTransaction.originalPurchaseDate)
        XCTAssertEqual("1.1.2", appTransaction.originalApplicationVersion)
        XCTAssertEqual("device_verification_value", appTransaction.deviceVerification)
        XCTAssertEqual(UUID(uuidString: "48ccfa42-7431-4f22-9908-7e88983e105a"), appTransaction.deviceVerificationNonce)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148700), appTransaction.preorderDate)
        XCTAssertEqual("71134", appTransaction.appTransactionId)
        XCTAssertEqual(PurchasePlatform.iOS, appTransaction.originalPlatform)
        XCTAssertEqual("iOS", appTransaction.rawOriginalPlatform)
        XCTAssertEqual(StoreType.consumer, appTransaction.storeType)
        XCTAssertEqual("CONSUMER", appTransaction.rawStoreType)
        TestingUtility.confirmCodableInternallyConsistent(appTransaction)
    }

    public func testRealtimeRequestDecoding() async throws {
        let signedRealtimeRequest = TestingUtility.createSignedDataFromJson("resources/models/decodedRealtimeRequest.json")

        let verifiedRequest = await TestingUtility.getSignedDataVerifier().verifyAndDecodeRealtimeRequest(signedPayload: signedRealtimeRequest)

        guard case .valid(let request) = verifiedRequest else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual("99371282", request.originalTransactionId)
        XCTAssertEqual(531412, request.appAppleId)
        XCTAssertEqual("com.example.product", request.productId)
        XCTAssertEqual("en-US", request.userLocale)
        XCTAssertEqual(UUID(uuidString: "3db5c98d-8acf-4e29-831e-8e1f82f9f6e9"), request.requestIdentifier)
        XCTAssertEqual(AppStoreEnvironment.localTesting, request.environment)
        XCTAssertEqual("LocalTesting", request.rawEnvironment)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), request.signedDate)
        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    public func testRescindConsentNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedRescindConsentNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)

        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.rescindConsent, notification.notificationType)
        XCTAssertEqual("RESCIND_CONSENT", notification.rawNotificationType)
        XCTAssertNil(notification.subtype)
        XCTAssertNil(notification.rawSubtype)
        XCTAssertEqual("002e14d5-51f5-4503-b5a8-c3a1af68eb20", notification.notificationUUID)
        XCTAssertEqual("2.0", notification.version)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), notification.signedDate)
        XCTAssertNil(notification.data)
        XCTAssertNil(notification.summary)
        XCTAssertNil(notification.externalPurchaseToken)
        XCTAssertNotNil(notification.appData)
        XCTAssertEqual(AppStoreEnvironment.localTesting, notification.appData!.environment)
        XCTAssertEqual("LocalTesting", notification.appData!.rawEnvironment)
        XCTAssertEqual(41234, notification.appData!.appAppleId)
        XCTAssertEqual("com.example", notification.appData!.bundleId)
        XCTAssertEqual("signed_app_transaction_info_value", notification.appData!.signedAppTransactionInfo)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    public func testUnclaimSeatsNotificationDecoding() async throws {
        let signedNotification = TestingUtility.createSignedDataFromJson("resources/models/signedUnclaimSeatsNotification.json")

        let verifiedNotification = await TestingUtility.getSignedDataVerifier().verifyAndDecodeNotification(signedPayload: signedNotification)

        guard case .valid(let notification) = verifiedNotification else {
            XCTAssertTrue(false)
            return
        }

        XCTAssertEqual(NotificationTypeV2.unclaimSeats, notification.notificationType)
        XCTAssertEqual("UNCLAIM_SEATS", notification.rawNotificationType)
        XCTAssertNil(notification.subtype)
        XCTAssertEqual("002e14d5-51f5-4503-b5a8-c3a1af68eb20", notification.notificationUUID)
        XCTAssertEqual("2.0", notification.version)
        XCTAssertEqual(Date(timeIntervalSince1970: 1698148900), notification.signedDate)
        XCTAssertNil(notification.data)
        XCTAssertNil(notification.appData)
        XCTAssertNotNil(notification.unclaimInfo)
        XCTAssertEqual(41234, notification.unclaimInfo!.appAppleId)
        XCTAssertEqual("com.example", notification.unclaimInfo!.bundleId)
        XCTAssertEqual(AppStoreEnvironment.localTesting, notification.unclaimInfo!.environment)
        XCTAssertEqual("LocalTesting", notification.unclaimInfo!.rawEnvironment)
        XCTAssertEqual("12345", notification.unclaimInfo!.originalTransactionId)
        XCTAssertEqual([UUID(uuidString: "8b2c4c4b-3a6f-4e1b-9d8e-6f0a1b2c3d4e")!, UUID(uuidString: "1f0e2d3c-4b5a-4968-8776-655443322110")!], notification.unclaimInfo!.unclaimSeatIds)
        TestingUtility.confirmCodableInternallyConsistent(notification)
    }

    public func testAppData() throws {
        let json = TestingUtility.readFile("resources/models/appData.json")
        let jsonDecoder = getJsonDecoder()

        let appData = try jsonDecoder.decode(AppData.self, from: json.data(using: .utf8)!)

        XCTAssertEqual(987654321, appData.appAppleId)
        XCTAssertEqual("com.example", appData.bundleId)
        XCTAssertEqual(AppStoreEnvironment.sandbox, appData.environment)
        XCTAssertEqual("Sandbox", appData.rawEnvironment)
        XCTAssertEqual("signed-app-transaction-info", appData.signedAppTransactionInfo)
    }

    public func testInitializersSetStoreTypeAndPreviousOriginalTransactionId() throws {
        let appTransaction = AppTransaction(receiptType: .sandbox, storeType: .consumer)
        XCTAssertEqual(StoreType.consumer, appTransaction.storeType)
        XCTAssertEqual("CONSUMER", appTransaction.rawStoreType)
        XCTAssertEqual("CONSUMER", AppTransaction(rawReceiptType: "Sandbox", rawStoreType: "CONSUMER").rawStoreType)

        let transaction = try JWSTransactionDecodedPayload(previousOriginalTransactionId: "11111", type: .consumable)
        XCTAssertEqual("11111", transaction.previousOriginalTransactionId)
        XCTAssertEqual("11111", try JWSTransactionDecodedPayload(previousOriginalTransactionId: "11111", rawType: "Consumable").previousOriginalTransactionId)
    }

    // Xcode-generated dates are not well formed, therefore we only compare to ms precision
    private func compareXcodeDates(_ first: Date, _ second: Date?) {
        XCTAssertEqual(floor((first.timeIntervalSince1970 * 1000)), floor(((second?.timeIntervalSince1970 ?? 0.0) * 1000)))
    }
}

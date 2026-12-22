// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

struct AppStoreServerAPIModelsTests {

    @Test func sendAttemptResultUnsupportedCharset() throws {
        #expect("UNSUPPORTED_CHARSET" == SendAttemptResult.unsupportedCharset.rawValue)
        #expect(SendAttemptResult.unsupportedCharset == SendAttemptResult(rawValue: "UNSUPPORTED_CHARSET"))

        let json = "{\"attemptDate\": 1698148900000, \"sendAttemptResult\": \"UNSUPPORTED_CHARSET\"}"
        let sendAttemptItem = try getJsonDecoder().decode(SendAttemptItem.self, from: json.data(using: .utf8)!)
        #expect(SendAttemptResult.unsupportedCharset == sendAttemptItem.sendAttemptResult)
        #expect("UNSUPPORTED_CHARSET" == sendAttemptItem.rawSendAttemptResult)

        let encoded = try getJsonEncoder().encode(SendAttemptItem(sendAttemptResult: .unsupportedCharset))
        let decodedJson = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("UNSUPPORTED_CHARSET" == decodedJson["sendAttemptResult"] as! String)
    }

    @available(*, deprecated, message: "Covers deprecated API")
    @Test func deliveryStatusV1DidNotDeliverDueToInGameCurrencyChange() throws {
        #expect(4 == DeliveryStatusV1.didNotDeliverDueToInGameCurrencyChange.rawValue)
        #expect(DeliveryStatusV1.didNotDeliverDueToInGameCurrencyChange == DeliveryStatusV1(rawValue: 4))

        let consumptionRequest = makeConsumptionRequestV1(deliveryStatus: .didNotDeliverDueToInGameCurrencyChange)
        #expect(4 == consumptionRequest.rawDeliveryStatus)
        #expect(DeliveryStatusV1.didNotDeliverDueToInGameCurrencyChange == consumptionRequest.deliveryStatus)
    }

    @Test func consumptionRequestDeliveryStatusSetter() throws {
        var consumptionRequest = try ConsumptionRequest(customerConsented: true, deliveryStatus: .delivered, sampleContentProvided: false)
        #expect(DeliveryStatus.delivered == consumptionRequest.deliveryStatus)
        #expect("DELIVERED" == consumptionRequest.rawDeliveryStatus)

        consumptionRequest.deliveryStatus = .undeliveredOther
        #expect(DeliveryStatus.undeliveredOther == consumptionRequest.deliveryStatus)
        #expect("UNDELIVERED_OTHER" == consumptionRequest.rawDeliveryStatus)

        consumptionRequest.deliveryStatus = nil
        #expect("UNDELIVERED_OTHER" == consumptionRequest.rawDeliveryStatus)

        let encoded = try getJsonEncoder().encode(consumptionRequest)
        let decodedJson = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("UNDELIVERED_OTHER" == decodedJson["deliveryStatus"] as! String)
        TestingUtility.confirmCodableInternallyConsistent(consumptionRequest)
    }

    @Test func updateAppAccountTokenRequestEncodesLowercaseUUID() throws {
        let updateAppAccountTokenRequest = UpdateAppAccountTokenRequest(appAccountToken: UUID(uuidString: "7389A31A-FB6D-4569-A2A6-DB7D85D84813")!)
        let encoded = try getJsonEncoder().encode(updateAppAccountTokenRequest)
        let decodedJson = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("7389a31a-fb6d-4569-a2a6-db7d85d84813" == decodedJson["appAccountToken"] as! String)

        let json = "{\"appAccountToken\": \"7389A31A-FB6D-4569-A2A6-DB7D85D84813\"}"
        let decoded = try getJsonDecoder().decode(UpdateAppAccountTokenRequest.self, from: json.data(using: .utf8)!)
        #expect(UUID(uuidString: "7389a31a-fb6d-4569-a2a6-db7d85d84813") == decoded.appAccountToken)
        TestingUtility.confirmCodableInternallyConsistent(updateAppAccountTokenRequest)
    }

    @Test func dateFieldsUseMillisecondsWithAnyEncoderAndDecoder() throws {
        let request = NotificationHistoryRequest(startDate: Date(timeIntervalSince1970: 1698148900.1239), endDate: Date(timeIntervalSince1970: 1698148950), onlyFailures: true)
        let plainData = try JSONEncoder().encode(request)
        let json = try JSONSerialization.jsonObject(with: plainData) as! NSDictionary
        #expect(1698148900123 == json["startDate"] as! Int64)
        #expect(1698148950000 == json["endDate"] as! Int64)
        #expect(try JSONSerialization.jsonObject(with: getJsonEncoder().encode(request)) as! NSDictionary == json)
        let decoded = try JSONDecoder().decode(NotificationHistoryRequest.self, from: plainData)
        #expect(Date(timeIntervalSince1970: 1698148900.123) == decoded.startDate)
        #expect(try getJsonDecoder().decode(NotificationHistoryRequest.self, from: plainData) == decoded)

        let item = SendAttemptItem(attemptDate: Date(timeIntervalSince1970: 1698148900.5), sendAttemptResult: .success)
        let itemJson = try JSONSerialization.jsonObject(with: JSONEncoder().encode(item)) as! [String: Any]
        #expect(1698148900500 == itemJson["attemptDate"] as! Int64)
        let itemDecoded = try JSONDecoder().decode(SendAttemptItem.self, from: "{\"attemptDate\": 1698148900500.25}".data(using: .utf8)!)
        #expect(Date(timeIntervalSince1970: 1698148900500.25 / 1000.0) == itemDecoded.attemptDate)
        let noDate = try JSONSerialization.jsonObject(with: JSONEncoder().encode(SendAttemptItem(sendAttemptResult: .success))) as! [String: Any]
        #expect(noDate["attemptDate"] == nil)
        #expect(try JSONDecoder().decode(SendAttemptItem.self, from: "{}".data(using: .utf8)!).attemptDate == nil)

        let transactionData = TestingUtility.readFile("resources/models/signedTransaction.json").data(using: .utf8)!
        let transaction = try JSONDecoder().decode(JWSTransactionDecodedPayload.self, from: transactionData)
        #expect(try getJsonDecoder().decode(JWSTransactionDecodedPayload.self, from: transactionData) == transaction)
        #expect(try JSONSerialization.jsonObject(with: getJsonEncoder().encode(transaction)) as! NSDictionary == JSONSerialization.jsonObject(with: JSONEncoder().encode(transaction)) as! NSDictionary)
    }

    @Test func extendRenewalDateRequestLimits() throws {
        let identifier128 = String(repeating: "a", count: 128)
        let identifier129 = String(repeating: "a", count: 129)
        for days: Int32 in [1, 90] {
            #expect(try days == ExtendRenewalDateRequest(extendByDays: days, extendReasonCode: .customerSatisfaction, requestIdentifier: identifier128).extendByDays)
            #expect(try days == ExtendRenewalDateRequest(extendByDays: days, rawExtendReasonCode: 99, requestIdentifier: identifier128).extendByDays)
            #expect(try days == MassExtendRenewalDateRequest(requestIdentifier: identifier128, extendByDays: days, extendReasonCode: .customerSatisfaction, productId: "com.example.productId").extendByDays)
            #expect(try days == MassExtendRenewalDateRequest(requestIdentifier: identifier128, extendByDays: days, rawExtendReasonCode: 99, productId: "com.example.productId").extendByDays)
        }
        for days: Int32 in [0, 91] {
            assertThrows(ExtendRenewalDateRequest.ValidationError.extendByDaysOutOfRange, try ExtendRenewalDateRequest(extendByDays: days, extendReasonCode: .customerSatisfaction, requestIdentifier: "id"))
            assertThrows(ExtendRenewalDateRequest.ValidationError.extendByDaysOutOfRange, try ExtendRenewalDateRequest(extendByDays: days, rawExtendReasonCode: 99, requestIdentifier: "id"))
            assertThrows(MassExtendRenewalDateRequest.ValidationError.extendByDaysOutOfRange, try MassExtendRenewalDateRequest(requestIdentifier: "id", extendByDays: days, extendReasonCode: .customerSatisfaction, productId: "com.example.productId"))
            assertThrows(MassExtendRenewalDateRequest.ValidationError.extendByDaysOutOfRange, try MassExtendRenewalDateRequest(requestIdentifier: "id", extendByDays: days, rawExtendReasonCode: 99, productId: "com.example.productId"))
        }
        assertThrows(ExtendRenewalDateRequest.ValidationError.requestIdentifierTooLong, try ExtendRenewalDateRequest(extendByDays: 45, extendReasonCode: .customerSatisfaction, requestIdentifier: identifier129))
        assertThrows(ExtendRenewalDateRequest.ValidationError.requestIdentifierTooLong, try ExtendRenewalDateRequest(extendByDays: 45, rawExtendReasonCode: 99, requestIdentifier: identifier129))
        assertThrows(MassExtendRenewalDateRequest.ValidationError.requestIdentifierTooLong, try MassExtendRenewalDateRequest(requestIdentifier: identifier129, extendByDays: 45, extendReasonCode: .customerSatisfaction, productId: "com.example.productId"))
        assertThrows(MassExtendRenewalDateRequest.ValidationError.requestIdentifierTooLong, try MassExtendRenewalDateRequest(requestIdentifier: identifier129, extendByDays: 45, rawExtendReasonCode: 99, productId: "com.example.productId"))

        #expect(try ["USA", "CA"] == MassExtendRenewalDateRequest(requestIdentifier: "id", extendByDays: 45, extendReasonCode: .customerSatisfaction, productId: "com.example.productId", storefrontCountryCodes: ["USA", "CA"]).storefrontCountryCodes)
        #expect(try MassExtendRenewalDateRequest(requestIdentifier: "id", extendByDays: 45, extendReasonCode: .customerSatisfaction, productId: "com.example.productId", storefrontCountryCodes: nil).storefrontCountryCodes == nil)
        assertThrows(MassExtendRenewalDateRequest.ValidationError.storefrontCountryCodeTooLong, try MassExtendRenewalDateRequest(requestIdentifier: "id", extendByDays: 45, extendReasonCode: .customerSatisfaction, productId: "com.example.productId", storefrontCountryCodes: ["USA", "ABCD"]))
        assertThrows(MassExtendRenewalDateRequest.ValidationError.storefrontCountryCodeTooLong, try MassExtendRenewalDateRequest(requestIdentifier: "id", extendByDays: 45, rawExtendReasonCode: 99, productId: "com.example.productId", storefrontCountryCodes: ["ABCD"]))
    }

    @Test func consumptionRequestConsumptionPercentageLimits() throws {
        for percentage: Int32 in [0, 100000] {
            #expect(try percentage == ConsumptionRequest(customerConsented: true, deliveryStatus: .delivered, sampleContentProvided: false, consumptionPercentage: percentage).consumptionPercentage)
            #expect(try percentage == ConsumptionRequest(customerConsented: true, rawDeliveryStatus: "DELIVERED", sampleContentProvided: false, consumptionPercentage: percentage).consumptionPercentage)
        }
        #expect(try ConsumptionRequest(customerConsented: true, deliveryStatus: .delivered, sampleContentProvided: false).consumptionPercentage == nil)
        for percentage: Int32 in [-1, 100001] {
            assertThrows(ConsumptionRequest.ValidationError.consumptionPercentageOutOfRange, try ConsumptionRequest(customerConsented: true, deliveryStatus: .delivered, sampleContentProvided: false, consumptionPercentage: percentage))
            assertThrows(ConsumptionRequest.ValidationError.consumptionPercentageOutOfRange, try ConsumptionRequest(customerConsented: true, rawDeliveryStatus: "DELIVERED", sampleContentProvided: false, consumptionPercentage: percentage))
        }
    }

    private func assertThrows<E: Error & Equatable, T>(_ expected: E, _ expression: @autoclosure () throws -> T, sourceLocation: SourceLocation = #_sourceLocation) {
        #expect(throws: expected, sourceLocation: sourceLocation) { try expression() }
    }

    @Test func jwsTransactionDecodedPayloadReencodesLowercaseAppAccountToken() throws {
        let json = TestingUtility.readFile("resources/models/signedTransaction.json")
        let transaction = try getJsonDecoder().decode(JWSTransactionDecodedPayload.self, from: json.data(using: .utf8)!)
        #expect(UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138") == transaction.appAccountToken)
        let encoded = try getJsonEncoder().encode(transaction)
        let decodedJson = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("7e3fb20b-4cdb-47cc-936d-99d65f608138" == decodedJson["appAccountToken"] as? String)
    }

    @available(*, deprecated, message: "Covers deprecated API")
    @Test func consumptionRequestV1EncodesLowercaseAppAccountToken() throws {
        var consumptionRequest = makeConsumptionRequestV1(appAccountToken: UUID(uuidString: "7389A31A-FB6D-4569-A2A6-DB7D85D84813")!)
        var encoded = try getJsonEncoder().encode(consumptionRequest)
        var decodedJson = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("7389a31a-fb6d-4569-a2a6-db7d85d84813" == decodedJson["appAccountToken"] as! String)
        #expect(UUID(uuidString: "7389a31a-fb6d-4569-a2a6-db7d85d84813") == consumptionRequest.appAccountToken)
        TestingUtility.confirmCodableInternallyConsistent(consumptionRequest)

        consumptionRequest.appAccountToken = UUID(uuidString: "550E8400-E29B-41D4-A716-446655440000")!
        encoded = try getJsonEncoder().encode(consumptionRequest)
        decodedJson = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("550e8400-e29b-41d4-a716-446655440000" == decodedJson["appAccountToken"] as! String)

        consumptionRequest.appAccountToken = nil
        encoded = try getJsonEncoder().encode(consumptionRequest)
        decodedJson = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("" == decodedJson["appAccountToken"] as! String)
    }

    @available(*, deprecated, message: "Covers deprecated API")
    @Test func consumptionRequestV1RequiredFields() throws {
        let consumptionRequest = makeConsumptionRequestV1()
        let json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(consumptionRequest)) as! [String: Any]
        #expect(true == json["customerConsented"] as? Bool)
        #expect(1 == json["consumptionStatus"] as? Int)
        #expect(1 == json["platform"] as? Int)
        #expect(false == json["sampleContentProvided"] as? Bool)
        #expect(0 == json["deliveryStatus"] as? Int)
        #expect("" == json["appAccountToken"] as? String)
        #expect(0 == json["accountTenure"] as? Int)
        #expect(0 == json["playTime"] as? Int)
        #expect(0 == json["lifetimeDollarsRefunded"] as? Int)
        #expect(0 == json["lifetimeDollarsPurchased"] as? Int)
        #expect(0 == json["userStatus"] as? Int)
        #expect(json["refundPreference"] == nil)

        var jsonWithRefundPreference = json
        jsonWithRefundPreference["refundPreference"] = 1
        TestingUtility.confirmRequiredKeys(ConsumptionRequestV1.self, jsonWithRefundPreference, requiredKeys: ["customerConsented", "consumptionStatus", "platform", "sampleContentProvided", "deliveryStatus", "appAccountToken", "accountTenure", "playTime", "lifetimeDollarsRefunded", "lifetimeDollarsPurchased", "userStatus"])
    }

    @available(*, deprecated, message: "Covers deprecated API")
    @Test func consumptionRequestV1RequiredEnumSetters() throws {
        var consumptionRequest = makeConsumptionRequestV1()
        consumptionRequest.consumptionStatus = .fullyConsumed
        #expect(3 == consumptionRequest.rawConsumptionStatus)
        consumptionRequest.consumptionStatus = nil
        #expect(3 == consumptionRequest.rawConsumptionStatus)
        #expect(ConsumptionStatus.fullyConsumed == consumptionRequest.consumptionStatus)

        let unknownValues = ConsumptionRequestV1(rawAccountTenure: 99, appAccountToken: nil, rawConsumptionStatus: 99, customerConsented: true, rawDeliveryStatus: 99, rawLifetimeDollarsPurchased: 99, rawLifetimeDollarsRefunded: 99, rawPlatform: 99, rawPlayTime: 99, sampleContentProvided: true, rawUserStatus: 99)
        #expect(unknownValues.consumptionStatus == nil)
        #expect(99 == unknownValues.rawConsumptionStatus)
        #expect(unknownValues.userStatus == nil)
        #expect(99 == unknownValues.rawUserStatus)
        TestingUtility.confirmCodableInternallyConsistent(unknownValues)
    }

    @Test func extendRenewalDateRequestRequiredFields() throws {
        let request = try ExtendRenewalDateRequest(extendByDays: 45, extendReasonCode: .customerSatisfaction, requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac")
        let json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(request)) as! [String: Any]
        #expect(45 == json["extendByDays"] as? Int)
        #expect(1 == json["extendReasonCode"] as? Int)
        #expect("fdf964a4-233b-486c-aac1-97d8d52688ac" == json["requestIdentifier"] as? String)
        TestingUtility.confirmRequiredKeys(ExtendRenewalDateRequest.self, json, requiredKeys: ["extendByDays", "extendReasonCode", "requestIdentifier"])
    }

    @Test func massExtendRenewalDateRequestRequiredFields() throws {
        let request = try MassExtendRenewalDateRequest(requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac", extendByDays: 45, extendReasonCode: .customerSatisfaction, productId: "com.example.productId")
        #expect(request.storefrontCountryCodes == nil)
        var json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(request)) as! [String: Any]
        #expect(45 == json["extendByDays"] as? Int)
        #expect(1 == json["extendReasonCode"] as? Int)
        #expect("fdf964a4-233b-486c-aac1-97d8d52688ac" == json["requestIdentifier"] as? String)
        #expect("com.example.productId" == json["productId"] as? String)
        #expect(json["storefrontCountryCodes"] == nil)
        json["storefrontCountryCodes"] = ["USA", "MEX"]
        TestingUtility.confirmRequiredKeys(MassExtendRenewalDateRequest.self, json, requiredKeys: ["extendByDays", "extendReasonCode", "requestIdentifier", "productId"])
    }

    @Test func notificationHistoryRequestRequiredFields() throws {
        let request = NotificationHistoryRequest(startDate: Date(timeIntervalSince1970: 1698148900), endDate: Date(timeIntervalSince1970: 1698148950))
        var json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(request)) as! [String: Any]
        #expect(1698148900000 == json["startDate"] as? Int)
        #expect(1698148950000 == json["endDate"] as? Int)
        #expect(2 == json.count)
        json["notificationType"] = "SUBSCRIBED"
        json["notificationSubtype"] = "INITIAL_BUY"
        json["transactionId"] = "999733843"
        json["onlyFailures"] = true
        TestingUtility.confirmRequiredKeys(NotificationHistoryRequest.self, json, requiredKeys: ["startDate", "endDate"])
    }

    @Test func extendRenewalDateRequestUnknownExtendReasonCode() throws {
        var request = try ExtendRenewalDateRequest(extendByDays: 45, rawExtendReasonCode: 99, requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac")
        #expect(request.extendReasonCode == nil)
        #expect(99 == request.rawExtendReasonCode)
        let json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(request)) as! [String: Any]
        #expect(99 == json["extendReasonCode"] as? Int)
        let decoded = try getJsonDecoder().decode(ExtendRenewalDateRequest.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(request == decoded)
        #expect(decoded.extendReasonCode == nil)
        #expect(99 == decoded.rawExtendReasonCode)

        request.extendReasonCode = .serviceIssueOrOutage
        #expect(ExtendReasonCode.serviceIssueOrOutage == request.extendReasonCode)
        #expect(3 == request.rawExtendReasonCode)
        request.extendReasonCode = nil
        #expect(3 == request.rawExtendReasonCode)

        let typed = try ExtendRenewalDateRequest(extendByDays: 45, extendReasonCode: .other, requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac")
        #expect(ExtendReasonCode.other == typed.extendReasonCode)
        #expect(2 == typed.rawExtendReasonCode)
        #expect(try typed == ExtendRenewalDateRequest(extendByDays: 45, rawExtendReasonCode: 2, requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac"))
        TestingUtility.confirmCodableInternallyConsistent(typed)
    }

    @Test func massExtendRenewalDateRequestUnknownExtendReasonCode() throws {
        var request = try MassExtendRenewalDateRequest(requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac", extendByDays: 45, rawExtendReasonCode: 99, productId: "com.example.productId")
        #expect(request.extendReasonCode == nil)
        #expect(99 == request.rawExtendReasonCode)
        let json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(request)) as! [String: Any]
        #expect(99 == json["extendReasonCode"] as? Int)
        let decoded = try getJsonDecoder().decode(MassExtendRenewalDateRequest.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(request == decoded)
        #expect(decoded.extendReasonCode == nil)
        #expect(99 == decoded.rawExtendReasonCode)

        request.extendReasonCode = .customerSatisfaction
        #expect(ExtendReasonCode.customerSatisfaction == request.extendReasonCode)
        #expect(1 == request.rawExtendReasonCode)
        request.extendReasonCode = nil
        #expect(1 == request.rawExtendReasonCode)

        let typed = try MassExtendRenewalDateRequest(requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac", extendByDays: 45, extendReasonCode: .serviceIssueOrOutage, productId: "com.example.productId", storefrontCountryCodes: ["USA"])
        #expect(ExtendReasonCode.serviceIssueOrOutage == typed.extendReasonCode)
        #expect(3 == typed.rawExtendReasonCode)
        #expect(try typed == MassExtendRenewalDateRequest(requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac", extendByDays: 45, rawExtendReasonCode: 3, productId: "com.example.productId", storefrontCountryCodes: ["USA"]))
        TestingUtility.confirmCodableInternallyConsistent(typed)
    }

    @Test func notificationHistoryRequestUnknownNotificationTypeAndSubtype() throws {
        let startDate = Date(timeIntervalSince1970: 1698148900)
        let endDate = Date(timeIntervalSince1970: 1698148950)
        var request = NotificationHistoryRequest(startDate: startDate, endDate: endDate, rawNotificationType: "NEW_NOTIFICATION_TYPE", rawNotificationSubtype: "NEW_SUBTYPE")
        #expect(request.notificationType == nil)
        #expect(request.notificationSubtype == nil)
        #expect("NEW_NOTIFICATION_TYPE" == request.rawNotificationType)
        #expect("NEW_SUBTYPE" == request.rawNotificationSubtype)
        let json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(request)) as! [String: Any]
        #expect("NEW_NOTIFICATION_TYPE" == json["notificationType"] as? String)
        #expect("NEW_SUBTYPE" == json["notificationSubtype"] as? String)
        let decoded = try getJsonDecoder().decode(NotificationHistoryRequest.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(request == decoded)
        #expect("NEW_NOTIFICATION_TYPE" == decoded.rawNotificationType)
        #expect("NEW_SUBTYPE" == decoded.rawNotificationSubtype)

        request.notificationType = .subscribed
        request.notificationSubtype = .initialBuy
        #expect(NotificationTypeV2.subscribed == request.notificationType)
        #expect(Subtype.initialBuy == request.notificationSubtype)
        #expect("SUBSCRIBED" == request.rawNotificationType)
        #expect("INITIAL_BUY" == request.rawNotificationSubtype)
        request.notificationType = nil
        request.notificationSubtype = nil
        #expect(request.rawNotificationType == nil)
        #expect(request.rawNotificationSubtype == nil)

        let subtypeOnly = NotificationHistoryRequest(startDate: startDate, endDate: endDate, rawNotificationSubtype: "NEW_SUBTYPE", transactionId: "999733843")
        #expect(subtypeOnly.rawNotificationType == nil)
        #expect("NEW_SUBTYPE" == subtypeOnly.rawNotificationSubtype)
        #expect("999733843" == subtypeOnly.transactionId)
        let neither = NotificationHistoryRequest(startDate: startDate, endDate: endDate, onlyFailures: true)
        #expect(neither.rawNotificationType == nil)
        #expect(neither.rawNotificationSubtype == nil)

        let typed = NotificationHistoryRequest(startDate: startDate, endDate: endDate, notificationType: .didRenew, notificationSubtype: .billingRecovery)
        #expect(NotificationTypeV2.didRenew == typed.notificationType)
        #expect(Subtype.billingRecovery == typed.notificationSubtype)
        #expect("DID_RENEW" == typed.rawNotificationType)
        #expect("BILLING_RECOVERY" == typed.rawNotificationSubtype)
        #expect(typed == NotificationHistoryRequest(startDate: startDate, endDate: endDate, rawNotificationType: "DID_RENEW", rawNotificationSubtype: "BILLING_RECOVERY"))
        TestingUtility.confirmCodableInternallyConsistent(typed)
    }

    @Test func externalPurchaseTokenRequiredFields() throws {
        let token = ExternalPurchaseToken(externalPurchaseId: "b2158121-7af9-49d4-9561-1f588205523e", tokenCreationDate: Date(timeIntervalSince1970: 1698148950), appAppleId: 55555, bundleId: "com.example", tokenType: nil)
        var json = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(token)) as! [String: Any]
        #expect("b2158121-7af9-49d4-9561-1f588205523e" == json["externalPurchaseId"] as? String)
        #expect(1698148950000 == json["tokenCreationDate"] as? Int64)
        #expect(55555 == json["appAppleId"] as? Int64)
        #expect("com.example" == json["bundleId"] as? String)
        #expect(4 == json.count)
        json["tokenType"] = "ACQUISITION"
        json["tokenExpirationDate"] = 1698149000000
        TestingUtility.confirmRequiredKeys(ExternalPurchaseToken.self, json, requiredKeys: ["externalPurchaseId", "tokenCreationDate", "appAppleId", "bundleId"])
    }

    @Test func decodedModelsCheckTheirDocumentedLimits() throws {
        #expect(try 12 == decode(TransactionCommitmentInfo.self, "{\"billingPeriodNumber\": 12}").billingPeriodNumber)
        #expect(try 1 == decode(TransactionCommitmentInfo.self, "{\"billingPeriodNumber\": 1}").billingPeriodNumber)
        #expect(try 100000 == decode(JWSTransactionDecodedPayload.self, "{\"revocationPercentage\": 100000}").revocationPercentage)
        #expect(try 0 == decode(JWSTransactionDecodedPayload.self, "{\"revocationPercentage\": 0}").revocationPercentage)
        #expect(try ["USA"] == decode(Summary.self, "{\"storefrontCountryCodes\": [\"USA\"]}").storefrontCountryCodes)
        let requestIdentifier = String(repeating: "a", count: 128)
        #expect(try requestIdentifier == decode(MassExtendRenewalDateResponse.self, "{\"requestIdentifier\": \"\(requestIdentifier)\"}").requestIdentifier)
        #expect(try requestIdentifier == decode(MassExtendRenewalDateStatusResponse.self, "{\"requestIdentifier\": \"\(requestIdentifier)\"}").requestIdentifier)
        let realtimeURL = String(repeating: "a", count: 256)
        #expect(try realtimeURL == decode(RealtimeUrlResponse.self, "{\"realtimeURL\": \"\(realtimeURL)\"}").realtimeURL)

        #expect(throws: (any Error).self) { try decode(TransactionCommitmentInfo.self, "{\"billingPeriodNumber\": 0}") }
        #expect(throws: (any Error).self) { try decode(TransactionCommitmentInfo.self, "{\"billingPeriodNumber\": 13}") }
        #expect(throws: (any Error).self) { try decode(JWSTransactionDecodedPayload.self, "{\"revocationPercentage\": -1}") }
        #expect(throws: (any Error).self) { try decode(JWSTransactionDecodedPayload.self, "{\"revocationPercentage\": 100001}") }
        #expect(throws: (any Error).self) { try decode(Summary.self, "{\"storefrontCountryCodes\": [\"USAA\"]}") }
        #expect(throws: (any Error).self) { try decode(MassExtendRenewalDateResponse.self, "{\"requestIdentifier\": \"\(requestIdentifier)a\"}") }
        #expect(throws: (any Error).self) { try decode(MassExtendRenewalDateStatusResponse.self, "{\"requestIdentifier\": \"\(requestIdentifier)a\"}") }
        #expect(throws: (any Error).self) { try decode(RealtimeUrlResponse.self, "{\"realtimeURL\": \"\(realtimeURL)a\"}") }

        var info = try TransactionCommitmentInfo(billingPeriodNumber: 12)
        info.billingPeriodNumber = 13
        #expect(throws: (any Error).self) { try getJsonEncoder().encode(info) }
    }

    private func decode<T: Decodable>(_ type: T.Type, _ json: String) throws -> T {
        return try getJsonDecoder().decode(type, from: json.data(using: .utf8)!)
    }

    @Test func summaryRequestIdentifierIsUUID() throws {
        let json = "{\"bundleId\": \"com.example\", \"requestIdentifier\": \"EFB27071-45A4-4ACA-9854-2A1E9146F265\"}"
        let summary = try getJsonDecoder().decode(Summary.self, from: json.data(using: .utf8)!)
        #expect(UUID(uuidString: "efb27071-45a4-4aca-9854-2a1e9146f265") == summary.requestIdentifier)
        let encoded = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(summary)) as! [String: Any]
        #expect("efb27071-45a4-4aca-9854-2a1e9146f265" == encoded["requestIdentifier"] as? String)

        let invalid = "{\"bundleId\": \"com.example\", \"requestIdentifier\": \"not-a-uuid\"}"
        #expect(throws: (any Error).self) { try getJsonDecoder().decode(Summary.self, from: invalid.data(using: .utf8)!) }
    }

    @Test func initWithoutEnumParametersIsNotAmbiguous() throws {
        let summary = try Summary(bundleId: "com.example")
        #expect("com.example" == summary.bundleId)
        #expect(summary.rawEnvironment == nil)
        let payload = try JWSTransactionDecodedPayload(transactionId: "23456")
        #expect("23456" == payload.transactionId)
        #expect(payload.rawType == nil)
    }

    @available(*, deprecated, message: "Covers deprecated API")
    private func makeConsumptionRequestV1(deliveryStatus: DeliveryStatusV1 = .deliveredAndWorkingProperly, appAccountToken: UUID? = nil) -> ConsumptionRequestV1 {
        return ConsumptionRequestV1(accountTenure: .undeclared, appAccountToken: appAccountToken, consumptionStatus: .notConsumed, customerConsented: true, deliveryStatus: deliveryStatus, lifetimeDollarsPurchased: .undeclared, lifetimeDollarsRefunded: .undeclared, platform: .apple, playTime: .undeclared, sampleContentProvided: false, userStatus: .undeclared)
    }
}

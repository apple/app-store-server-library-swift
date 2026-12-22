// Copyright (c) 2023 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

import AsyncHTTPClient
import NIOHTTP1
import NIOFoundationCompat
import JWTKit

struct AppStoreServerAPIClientTests {

    typealias RequestVerifier = @Sendable (HTTPClientRequest, Data?) throws -> ()
    
    @Test func extendRenewalDateForAllActiveSubscribers() async throws {
        let client = try await getClientWithBody("resources/models/extendRenewalDateForAllActiveSubscribersResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/inApps/v1/subscriptions/extend/mass" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(45 == decodedJson["extendByDays"] as! Int)
            #expect(1 == decodedJson["extendReasonCode"] as! Int)
            #expect("fdf964a4-233b-486c-aac1-97d8d52688ac" == decodedJson["requestIdentifier"] as! String)
            #expect(["USA", "MEX"] == decodedJson["storefrontCountryCodes"] as! [String])
            #expect("com.example.productId" == decodedJson["productId"] as! String)
        }
        
        let extendRenewalDateRequest = try MassExtendRenewalDateRequest(
            requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac",
            extendByDays: 45,
            extendReasonCode: .customerSatisfaction,
            productId: "com.example.productId",
            storefrontCountryCodes: ["USA", "MEX"]
        )
        
        TestingUtility.confirmCodableInternallyConsistent(extendRenewalDateRequest)
        
        let response = await client.extendRenewalDateForAllActiveSubscribers(massExtendRenewalDateRequest: extendRenewalDateRequest)
        
        guard case .success(let massExtendRenewalDateResponse) = response else {
            Issue.record()
            return
        }
        #expect("758883e8-151b-47b7-abd0-60c4d804c2f5" == massExtendRenewalDateResponse.requestIdentifier)
        TestingUtility.confirmCodableInternallyConsistent(massExtendRenewalDateResponse)
    }
    
    @Test func extendSubscriptionRenewalDate() async throws {
        let client = try await getClientWithBody("resources/models/extendSubscriptionRenewalDateResponse.json") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/subscriptions/extend/4124214" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(45 == decodedJson["extendByDays"] as! Int)
            #expect(1 == decodedJson["extendReasonCode"] as! Int)
            #expect("fdf964a4-233b-486c-aac1-97d8d52688ac" == decodedJson["requestIdentifier"] as! String)
        }
        
        let extendRenewalDateRequest = try ExtendRenewalDateRequest(
            extendByDays: 45,
            extendReasonCode: ExtendReasonCode.customerSatisfaction,
            requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac")
        
        TestingUtility.confirmCodableInternallyConsistent(extendRenewalDateRequest)
        
        let response = await client.extendSubscriptionRenewalDate(originalTransactionId: "4124214", extendRenewalDateRequest: extendRenewalDateRequest)
        
        guard case .success(let extendRenewalDateResponse) = response else {
            Issue.record()
            return
        }
        #expect("2312412" == extendRenewalDateResponse.originalTransactionId)
        #expect("9993" == extendRenewalDateResponse.webOrderLineItemId)
        #expect(true == extendRenewalDateResponse.success)
        #expect(Date(timeIntervalSince1970: 1698148900) == extendRenewalDateResponse.effectiveDate)
        TestingUtility.confirmCodableInternallyConsistent(extendRenewalDateResponse)
    }

    @Test func extendSubscriptionRenewalDateWithUnknownExtendReasonCode() async throws {
        let client = try await getClientWithBody("resources/models/extendSubscriptionRenewalDateResponse.json") { request, body in
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(99 == decodedJson["extendReasonCode"] as! Int)
        }

        let extendRenewalDateRequest = try ExtendRenewalDateRequest(
            extendByDays: 45,
            rawExtendReasonCode: 99,
            requestIdentifier: "fdf964a4-233b-486c-aac1-97d8d52688ac")

        let response = await client.extendSubscriptionRenewalDate(originalTransactionId: "4124214", extendRenewalDateRequest: extendRenewalDateRequest)

        guard case .success = response else {
            Issue.record()
            return
        }
    }
    
    @Test func getAllSubscriptionStatuses() async throws {
        let client = try await getClientWithBody("resources/models/getAllSubscriptionStatusesResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/subscriptions/4321?status=2&status=1" == request.url)
            #expect(request.body == nil)
        }
        
        let response = await client.getAllSubscriptionStatuses(anyTransactionId: "4321", status: [Status.expired, Status.active])
        
        guard case .success(let statusResponse) = response else {
            Issue.record()
            return
        }
        #expect(AppStoreEnvironment.localTesting == statusResponse.environment)
        #expect("LocalTesting" == statusResponse.rawEnvironment)
        #expect("com.example" == statusResponse.bundleId)
        #expect(5454545 == statusResponse.appAppleId)
        
        let item = SubscriptionGroupIdentifierItem(
            subscriptionGroupIdentifier: "sub_group_one",
            lastTransactions: [
                LastTransactionsItem(
                    originalTransactionId: "3749183",
                    status: Status.active,
                    signedRenewalInfo: "signed_renewal_one",
                    signedTransactionInfo: "signed_transaction_one"
                ), LastTransactionsItem(
                    originalTransactionId: "5314314134",
                    status: Status.revoked,
                    signedRenewalInfo: "signed_renewal_two",
                    signedTransactionInfo: "signed_transaction_two"
                )
            ])
        let secondItem = SubscriptionGroupIdentifierItem(
            subscriptionGroupIdentifier: "sub_group_two",
            lastTransactions: [
                LastTransactionsItem(
                    originalTransactionId: "3413453",
                    status: Status.expired,
                    signedRenewalInfo: "signed_renewal_three",
                    signedTransactionInfo: "signed_transaction_three"
                )])
        #expect([item, secondItem] == statusResponse.data)
        TestingUtility.confirmCodableInternallyConsistent(statusResponse)
    }
    
    @Test func getRefundHistory() async throws {
        let client = try await getClientWithBody("resources/models/getRefundHistoryResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v2/refund/lookup/555555?revision=revision_input" == request.url)
            #expect(request.body == nil)
        }
        
        let response = await client.getRefundHistory(anyTransactionId: "555555", revision: "revision_input")
        
        guard case .success(let refundHistoryResponse) = response else {
            Issue.record()
            return
        }
        #expect(["signed_transaction_one", "signed_transaction_two"] == refundHistoryResponse.signedTransactions)
        #expect("revision_output" == refundHistoryResponse.revision)
        #expect(true == refundHistoryResponse.hasMore)
        TestingUtility.confirmCodableInternallyConsistent(refundHistoryResponse)
    }
    
    @Test func getStatusOfSubscriptionRenewalDateExtensions() async throws {
        let client = try await getClientWithBody("resources/models/getStatusOfSubscriptionRenewalDateExtensionsResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/subscriptions/extend/mass/20fba8a0-2b80-4a7d-a17f-85c1854727f8/com.example.product" == request.url)
            #expect(request.body == nil)
        }
        
        let response = await client.getStatusOfSubscriptionRenewalDateExtensions(requestIdentifier: "com.example.product", productId: "20fba8a0-2b80-4a7d-a17f-85c1854727f8")
        
        guard case .success(let massExtendRenewalDateStatusResponse) = response else {
            Issue.record()
            return
        }
        #expect("20fba8a0-2b80-4a7d-a17f-85c1854727f8" == massExtendRenewalDateStatusResponse.requestIdentifier)
        #expect(true == massExtendRenewalDateStatusResponse.complete)
        #expect(Date(timeIntervalSince1970: 1698148900) == massExtendRenewalDateStatusResponse.completeDate)
        #expect(30 == massExtendRenewalDateStatusResponse.succeededCount)
        #expect(2 == massExtendRenewalDateStatusResponse.failedCount)
        TestingUtility.confirmCodableInternallyConsistent(massExtendRenewalDateStatusResponse)
    }
    
    @Test func getTestNotificationStatus() async throws {
        let client = try await getClientWithBody("resources/models/getTestNotificationStatusResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/notifications/test/8cd2974c-f905-492a-bf9a-b2f47c791d19" == request.url)
            #expect(request.body == nil)
        }
        
        let response = await client.getTestNotificationStatus(testNotificationToken: "8cd2974c-f905-492a-bf9a-b2f47c791d19")
        
        guard case .success(let checkTestNotificationResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_payload" == checkTestNotificationResponse.signedPayload)
        let sendAttemptItems = [
            SendAttemptItem(
                attemptDate: Date(timeIntervalSince1970: 1698148900),
                sendAttemptResult: SendAttemptResult.noResponse
            ), SendAttemptItem(
                attemptDate: Date(timeIntervalSince1970: 1698148950),
                sendAttemptResult: SendAttemptResult.success
            )
        ]
        #expect(sendAttemptItems == checkTestNotificationResponse.sendAttempts)
        TestingUtility.confirmCodableInternallyConsistent(checkTestNotificationResponse)
    }
    
    @Test func getNotificationHistory() async throws {
        let client = try await getClientWithBody("resources/models/getNotificationHistoryResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/inApps/v1/notifications/history?paginationToken=a036bc0e-52b8-4bee-82fc-8c24cb6715d6" == request.url)
            
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(1698148900000 == decodedJson["startDate"] as! Int)
            #expect(1698148950000 == decodedJson["endDate"] as! Int)
            #expect("SUBSCRIBED" == decodedJson["notificationType"] as! String)
            #expect("INITIAL_BUY" == decodedJson["notificationSubtype"] as! String)
            #expect("999733843" == decodedJson["transactionId"] as! String)
            #expect(true == decodedJson["onlyFailures"] as! Bool)
        }
        
        let notificationHistoryRequest = NotificationHistoryRequest(
            startDate: Date(timeIntervalSince1970: 1698148900),
            endDate: Date(timeIntervalSince1970: 1698148950),
            notificationType: NotificationTypeV2.subscribed,
            notificationSubtype: Subtype.initialBuy,
            onlyFailures: true,
            transactionId: "999733843"
        )
        
        TestingUtility.confirmCodableInternallyConsistent(notificationHistoryRequest)
        
        let response = await client.getNotificationHistory(paginationToken: "a036bc0e-52b8-4bee-82fc-8c24cb6715d6", notificationHistoryRequest: notificationHistoryRequest)
        
        guard case .success(let notificationHistoryResponse) = response else {
            Issue.record()
            return
        }
        #expect("57715481-805a-4283-8499-1c19b5d6b20a" == notificationHistoryResponse.paginationToken)
        #expect(true == notificationHistoryResponse.hasMore)
        let expectedNotificationHistory = [
            NotificationHistoryResponseItem(
                sendAttempts: [
                    SendAttemptItem(
                        attemptDate: Date(timeIntervalSince1970: 1698148900),
                        sendAttemptResult: SendAttemptResult.noResponse
                    ),
                    SendAttemptItem(
                        attemptDate: Date(timeIntervalSince1970: 1698148950),
                        sendAttemptResult: SendAttemptResult.success
                    )
                ], signedPayload: "signed_payload_one"
            ),
            NotificationHistoryResponseItem(
                sendAttempts: [
                    SendAttemptItem(
                        attemptDate: Date(timeIntervalSince1970: 1698148800),
                        sendAttemptResult: SendAttemptResult.circularRedirect
                    )
                ], signedPayload: "signed_payload_two"
            )
        ]
        #expect(expectedNotificationHistory == notificationHistoryResponse.notificationHistory)
        TestingUtility.confirmCodableInternallyConsistent(notificationHistoryResponse)
    }
    
    @Test func getNotificationHistoryWithMicrosecondValues() async throws {
        let client = try await getClientWithBody("resources/models/getNotificationHistoryResponse.json") { request, body in
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(1698148900000 == decodedJson["startDate"] as! Int)
            #expect(1698148950000 == decodedJson["endDate"] as! Int)
        }

        let notificationHistoryRequest = NotificationHistoryRequest(
            startDate: Date(timeIntervalSince1970: 1698148900).advanced(by: 0.000_9), // 900 microseconds
            endDate: Date(timeIntervalSince1970: 1698148950).advanced(by: 0.000_001), // 1 microsecond
            notificationType: NotificationTypeV2.subscribed,
            notificationSubtype: Subtype.initialBuy,
            onlyFailures: true,
            transactionId: "999733843"
        )

        let _ = await client.getNotificationHistory(paginationToken: "a036bc0e-52b8-4bee-82fc-8c24cb6715d6", notificationHistoryRequest: notificationHistoryRequest)
    }

    @Test func getNotificationHistoryWithUnknownNotificationTypeAndSubtype() async throws {
        let client = try await getClientWithBody("resources/models/getNotificationHistoryResponse.json") { request, body in
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("NEW_NOTIFICATION_TYPE" == decodedJson["notificationType"] as! String)
            #expect("NEW_SUBTYPE" == decodedJson["notificationSubtype"] as! String)
        }

        let notificationHistoryRequest = NotificationHistoryRequest(
            startDate: Date(timeIntervalSince1970: 1698148900),
            endDate: Date(timeIntervalSince1970: 1698148950),
            rawNotificationType: "NEW_NOTIFICATION_TYPE",
            rawNotificationSubtype: "NEW_SUBTYPE"
        )

        let response = await client.getNotificationHistory(paginationToken: nil, notificationHistoryRequest: notificationHistoryRequest)

        guard case .success = response else {
            Issue.record()
            return
        }
    }
    
    @available(*, deprecated, message: "Covers deprecated API")
    @Test func getTransactionHistoryV1() async throws {
        let client = try await getClientWithBody("resources/models/transactionHistoryResponse.json") { request, body in
            #expect(.GET == request.method)
            let url = request.url
            let urlComponents = URLComponents(string: url)
            #expect("/inApps/v1/history/1234" == urlComponents?.path)
            let params: [String: [String]] = (urlComponents?.queryItems?.reduce(into: [String:[String]](), { dict, item in
                dict[item.name, default: []].append(item.value!)
            }))!
            #expect(["revision_input"] == params["revision"])
            #expect(["123455"] == params["startDate"])
            #expect(["123456"] == params["endDate"])
            #expect(["com.example.1", "com.example.2"] == params["productId"])
            #expect(["CONSUMABLE", "AUTO_RENEWABLE"] == params["productType"])
            #expect(["ASCENDING"] == params["sort"])
            #expect(["sub_group_id", "sub_group_id_2"] == params["subscriptionGroupIdentifier"])
            #expect(["FAMILY_SHARED"] == params["inAppOwnershipType"])
            #expect(["false"] == params["revoked"])
            #expect(request.body == nil)
        }
        
        let request = TransactionHistoryRequest(
            startDate: Date(timeIntervalSince1970: 123.455),
            endDate: Date(timeIntervalSince1970: 123.456),
            productIds: ["com.example.1", "com.example.2"],
            productTypes: [.consumable, .autoRenewable],
            sort: TransactionHistoryRequest.Order.ascending,
            subscriptionGroupIdentifiers: ["sub_group_id", "sub_group_id_2"],
            inAppOwnershipType: InAppOwnershipType.familyShared,
            revoked: false
        )
        
        let response = await client.getTransactionHistory(anyTransactionId: "1234", revision: "revision_input", transactionHistoryRequest: request)
        
        guard case .success(let historyResponse) = response else {
            Issue.record()
            return
        }
        #expect("revision_output" == historyResponse.revision)
        #expect(true == historyResponse.hasMore)
        #expect("com.example" == historyResponse.bundleId)
        #expect(323232 == historyResponse.appAppleId)
        #expect(AppStoreEnvironment.localTesting == historyResponse.environment)
        #expect("LocalTesting" == historyResponse.rawEnvironment)
        #expect(["signed_transaction_value", "signed_transaction_value2"] == historyResponse.signedTransactions)
        TestingUtility.confirmCodableInternallyConsistent(historyResponse)
    }
    
    @Test func getTransactionHistoryV2() async throws {
        let client = try await getClientWithBody("resources/models/transactionHistoryResponse.json") { request, body in
            #expect(.GET == request.method)
            let url = request.url
            let urlComponents = URLComponents(string: url)
            #expect("/inApps/v2/history/1234" == urlComponents?.path)
            let params: [String: [String]] = (urlComponents?.queryItems?.reduce(into: [String:[String]](), { dict, item in
                dict[item.name, default: []].append(item.value!)
            }))!
            #expect(["revision_input"] == params["revision"])
            #expect(["123455"] == params["startDate"])
            #expect(["123456"] == params["endDate"])
            #expect(["com.example.1", "com.example.2"] == params["productId"])
            #expect(["CONSUMABLE", "AUTO_RENEWABLE"] == params["productType"])
            #expect(["ASCENDING"] == params["sort"])
            #expect(["sub_group_id", "sub_group_id_2"] == params["subscriptionGroupIdentifier"])
            #expect(["FAMILY_SHARED"] == params["inAppOwnershipType"])
            #expect(["false"] == params["revoked"])
            #expect(request.body == nil)
        }
        
        let request = TransactionHistoryRequest(
            startDate: Date(timeIntervalSince1970: 123.455),
            endDate: Date(timeIntervalSince1970: 123.456),
            productIds: ["com.example.1", "com.example.2"],
            productTypes: [.consumable, .autoRenewable],
            sort: TransactionHistoryRequest.Order.ascending,
            subscriptionGroupIdentifiers: ["sub_group_id", "sub_group_id_2"],
            inAppOwnershipType: InAppOwnershipType.familyShared,
            revoked: false
        )
        
        let response = await client.getTransactionHistory(anyTransactionId: "1234", revision: "revision_input", transactionHistoryRequest: request, version: .v2)
        
        guard case .success(let historyResponse) = response else {
            Issue.record()
            return
        }
        #expect("revision_output" == historyResponse.revision)
        #expect(true == historyResponse.hasMore)
        #expect("com.example" == historyResponse.bundleId)
        #expect(323232 == historyResponse.appAppleId)
        #expect(AppStoreEnvironment.localTesting == historyResponse.environment)
        #expect("LocalTesting" == historyResponse.rawEnvironment)
        #expect(["signed_transaction_value", "signed_transaction_value2"] == historyResponse.signedTransactions)
        TestingUtility.confirmCodableInternallyConsistent(historyResponse)
    }
    
    @Test func getTransactionInfo() async throws {
        let client = try await getClientWithBody("resources/models/transactionInfoResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/transactions/1234" == request.url)
            #expect(request.body == nil)
        }
        
        let response = await client.getTransactionInfo(transactionId: "1234")
        
        guard case .success(let transactionInfoResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_transaction_info_value" == transactionInfoResponse.signedTransactionInfo)
        TestingUtility.confirmCodableInternallyConsistent(transactionInfoResponse)
    }
    
    @Test func pathParametersArePercentEncoded() async throws {
        let client = try await getClientWithBody("resources/models/transactionInfoResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/transactions/..%2F..%2Fv1%2Fnotifications%2Ftest%3Ffoo%3Dbar%23fragment" == request.url)
        }

        let response = await client.getTransactionInfo(transactionId: "../../v1/notifications/test?foo=bar#fragment")

        guard case .success = response else {
            Issue.record()
            return
        }
    }

    @Test func multiplePathParametersArePercentEncoded() async throws {
        let client = try await getClientWithBody("resources/models/getDefaultMessageResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/default/com.example%2Fproduct/en%20US" == request.url)
        }

        let response = await client.getDefaultMessage(productId: "com.example/product", locale: "en US")

        guard case .success = response else {
            Issue.record()
            return
        }
    }

    @Test func dotAndEmptyPathParametersAreRejected() async throws {
        let client = try await getClientWithBody("resources/models/transactionInfoResponse.json") { request, body in
            Issue.record()
        }

        for pathParameter in ["..", ".", ""] {
            guard case .failure(let failure) = await client.getTransactionInfo(transactionId: pathParameter) else {
                Issue.record()
                return
            }
            #expect(failure.statusCode == nil)
            guard case .failure = await client.getDefaultMessage(productId: "com.example", locale: pathParameter) else {
                Issue.record()
                return
            }
        }
    }

    @Test func lookUpOrderId() async throws {
        let client = try await getClientWithBody("resources/models/lookupOrderIdResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/lookup/W002182" == request.url)
            #expect(request.body == nil)
        }
        
        let response = await client.lookUpOrderId(orderId: "W002182")
        
        guard case .success(let orderLookupResponse) = response else {
            Issue.record()
            return
        }
        #expect(OrderLookupStatus.invalid == orderLookupResponse.status)
        #expect(1 == orderLookupResponse.rawStatus)
        #expect(["signed_transaction_one", "signed_transaction_two"] == orderLookupResponse.signedTransactions)
        TestingUtility.confirmCodableInternallyConsistent(orderLookupResponse)
    }
    
    @Test func requestTestNotification() async throws {
        let client = try await getClientWithBody("resources/models/requestTestNotificationResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/inApps/v1/notifications/test" == request.url)
            #expect(request.body == nil)
        }
        
        let response = await client.requestTestNotification()
        
        guard case .success(let sendTestNotificationResponse) = response else {
            Issue.record()
            return
        }
        #expect("ce3af791-365e-4c60-841b-1674b43c1609" == sendTestNotificationResponse.testNotificationToken)
        TestingUtility.confirmCodableInternallyConsistent(sendTestNotificationResponse)
    }
    
    @available(*, deprecated, message: "Covers deprecated API")
    @Test func sendConsumptionData() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/transactions/consumption/49571273" == request.url)
            #expect(["application/json"] == request.headers["Content-Type"])
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(true == decodedJson["customerConsented"] as! Bool)
            #expect(1 == decodedJson["consumptionStatus"] as! Int)
            #expect(2 == decodedJson["platform"] as! Int)
            #expect(false == decodedJson["sampleContentProvided"] as! Bool)
            #expect(3 == decodedJson["deliveryStatus"] as! Int)
            #expect("7389a31a-fb6d-4569-a2a6-db7d85d84813" == decodedJson["appAccountToken"] as! String)
            #expect(4 == decodedJson["accountTenure"] as! Int)
            #expect(5 == decodedJson["playTime"] as! Int)
            #expect(6 == decodedJson["lifetimeDollarsRefunded"] as! Int)
            #expect(7 == decodedJson["lifetimeDollarsPurchased"] as! Int)
            #expect(4 == decodedJson["userStatus"] as! Int)
            #expect(3 == decodedJson["refundPreference"] as! Int)
        }

        let consumptionRequest = ConsumptionRequestV1(
            accountTenure: AccountTenure.thirtyDaysToNinetyDays,
            appAccountToken: UUID(uuidString: "7389a31a-fb6d-4569-a2a6-db7d85d84813"),
            consumptionStatus: ConsumptionStatus.notConsumed,
            customerConsented: true,
            deliveryStatus: DeliveryStatusV1.didNotDeliverDueToServerOutage,
            lifetimeDollarsPurchased: LifetimeDollarsPurchased.twoThousandDollarsOrGreater,
            lifetimeDollarsRefunded: LifetimeDollarsRefunded.oneThousandDollarsToOneThousandNineHundredNinetyNineDollarsAndNinetyNineCents,
            platform: Platform.nonApple,
            playTime: PlayTime.oneDayToFourDays,
            sampleContentProvided: false,
            userStatus: UserStatus.limitedAccess,
            refundPreference: RefundPreferenceV1.noPreference
        )
        TestingUtility.confirmCodableInternallyConsistent(consumptionRequest)

        let response = await client.sendConsumptionData(transactionId: "49571273", consumptionRequest: consumptionRequest)
        guard case .success(_) = response else {
            Issue.record()
            return
        }
    }
    
    @available(*, deprecated, message: "Covers deprecated API")
    @Test func sendConsumptionDataWithNullAppAccountToken() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/transactions/consumption/49571273" == request.url)
            #expect(["application/json"] == request.headers["Content-Type"])
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(true == decodedJson["customerConsented"] as! Bool)
            #expect(1 == decodedJson["consumptionStatus"] as! Int)
            #expect(2 == decodedJson["platform"] as! Int)
            #expect(false == decodedJson["sampleContentProvided"] as! Bool)
            #expect(3 == decodedJson["deliveryStatus"] as! Int)
            #expect("" == decodedJson["appAccountToken"] as! String)
            #expect(4 == decodedJson["accountTenure"] as! Int)
            #expect(5 == decodedJson["playTime"] as! Int)
            #expect(6 == decodedJson["lifetimeDollarsRefunded"] as! Int)
            #expect(7 == decodedJson["lifetimeDollarsPurchased"] as! Int)
            #expect(4 == decodedJson["userStatus"] as! Int)
        }

        let consumptionRequest = ConsumptionRequestV1(
            accountTenure: AccountTenure.thirtyDaysToNinetyDays,
            appAccountToken: nil,
            consumptionStatus: ConsumptionStatus.notConsumed,
            customerConsented: true,
            deliveryStatus: DeliveryStatusV1.didNotDeliverDueToServerOutage,
            lifetimeDollarsPurchased: LifetimeDollarsPurchased.twoThousandDollarsOrGreater,
            lifetimeDollarsRefunded: LifetimeDollarsRefunded.oneThousandDollarsToOneThousandNineHundredNinetyNineDollarsAndNinetyNineCents,
            platform: Platform.nonApple,
            playTime: PlayTime.oneDayToFourDays,
            sampleContentProvided: false,
            userStatus: UserStatus.limitedAccess
        )

        TestingUtility.confirmCodableInternallyConsistent(consumptionRequest)

        let response = await client.sendConsumptionData(transactionId: "49571273", consumptionRequest: consumptionRequest)
        guard case .success(_) = response else {
            Issue.record()
            return
        }
    }

    @Test func sendConsumptionInformation() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v2/transactions/consumption/49571273" == request.url)
            #expect(["application/json"] == request.headers["Content-Type"])
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(true == decodedJson["customerConsented"] as! Bool)
            #expect(false == decodedJson["sampleContentProvided"] as! Bool)
            #expect("DELIVERED" == decodedJson["deliveryStatus"] as! String)
            #expect(50000 == decodedJson["consumptionPercentage"] as! Int)
            #expect("GRANT_FULL" == decodedJson["refundPreference"] as! String)
        }

        let consumptionRequest = try ConsumptionRequest(
            customerConsented: true,
            deliveryStatus: DeliveryStatus.delivered,
            sampleContentProvided: false,
            consumptionPercentage: 50000,
            refundPreference: RefundPreference.grantFull
        )
        TestingUtility.confirmCodableInternallyConsistent(consumptionRequest)

        let response = await client.sendConsumptionInformation(transactionId: "49571273", consumptionRequest: consumptionRequest)
        guard case .success(_) = response else {
            Issue.record()
            return
        }
    }

    @Test func sendConsumptionInformationWithMinimalFields() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v2/transactions/consumption/49571273" == request.url)
            #expect(["application/json"] == request.headers["Content-Type"])
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect(true == decodedJson["customerConsented"] as! Bool)
            #expect(false == decodedJson["sampleContentProvided"] as! Bool)
            #expect("UNDELIVERED_QUALITY_ISSUE" == decodedJson["deliveryStatus"] as! String)
            #expect(decodedJson["consumptionPercentage"] == nil)
            #expect(decodedJson["refundPreference"] == nil)
        }

        let consumptionRequest = try ConsumptionRequest(
            customerConsented: true,
            deliveryStatus: DeliveryStatus.undeliveredQualityIssue,
            sampleContentProvided: false
        )
        TestingUtility.confirmCodableInternallyConsistent(consumptionRequest)

        let response = await client.sendConsumptionInformation(transactionId: "49571273", consumptionRequest: consumptionRequest)
        guard case .success(_) = response else {
            Issue.record()
            return
        }
    }

    @Test func sendConsumptionInformationConsumptionPercentageOutOfRangeError() async throws {
        let body = TestingUtility.readFile("resources/models/consumptionPercentageOutOfRangeError.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let consumptionRequest = try ConsumptionRequest(
            customerConsented: true,
            deliveryStatus: DeliveryStatus.delivered,
            sampleContentProvided: false,
            consumptionPercentage: 100000
        )
        let result = await client.sendConsumptionInformation(transactionId: "49571273", consumptionRequest: consumptionRequest)
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.consumptionPercentageOutOfRange == failure.apiError)
        #expect(4000207 == failure.rawApiError)
        #expect("Invalid request. The consumption percentage is outside the valid range." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    
    @Test func headers() async throws {
        let client = try await getClientWithBody("resources/models/transactionInfoResponse.json") { request, body in
            let headers = request.headers
            #expect(headers.first(name: "User-Agent")!.starts(with: "app-store-server-library/swift"))
            #expect("application/json" == headers.first(name: "Accept"))
            let authorization = headers.first(name: "Authorization")!
            #expect(authorization.starts(with: "Bearer "))
            let tokenComponents = authorization[authorization.index(authorization.startIndex, offsetBy: 7)...]
                .components(separatedBy: ".")
            guard let headerData = Data(base64Encoded: base64URLToBase64(tokenComponents[0])),
                  let payloadData = Data(base64Encoded: base64URLToBase64(tokenComponents[1])) else {
                Issue.record()
                return
            }
            let header = try JSONSerialization.jsonObject(with: headerData) as! [String: Any]
            let payload = try JSONSerialization.jsonObject(with: payloadData) as! [String: Any]
            
            #expect("appstoreconnect-v1" == payload["aud"] as! String)
            #expect("issuerId" == payload["iss"] as! String)
            #expect("keyId" == header["kid"] as! String)
            #expect("com.example" == payload["bid"] as! String)
            #expect("ES256" == header["alg"] as! String)
            let payloadString = String(decoding: payloadData, as: UTF8.self)
            #expect(payloadString.range(of: #""iat":[0-9]+[,}]"#, options: .regularExpression) != nil)
            #expect(payloadString.range(of: #""exp":[0-9]+[,}]"#, options: .regularExpression) != nil)
            let issuedAt = (payload["iat"] as! NSNumber).int64Value
            let expiration = (payload["exp"] as! NSNumber).int64Value
            #expect(abs(issuedAt - Int64(Date().timeIntervalSince1970)) <= 60)
            #expect(abs(expiration - issuedAt - 300) <= 1)
        }
        
        let _ = await client.getTransactionInfo(transactionId: "1234")
    }
    
    @Test func apiError() async throws {
        let body = TestingUtility.readFile("resources/models/apiException.json")
        let client = try await getAppStoreServerAPIClient(body, .internalServerError, nil)
        let result = await client.getTransactionInfo(transactionId: "1234")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(500 == failure.statusCode)
        #expect(APIError.generalInternal == failure.apiError)
        #expect(5000000 == failure.rawApiError)
        #expect("An unknown error occurred." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }
    
    @Test func apiTooManyRequests() async throws {
        let body = TestingUtility.readFile("resources/models/apiTooManyRequestsException.json")
        let client = try await getAppStoreServerAPIClient(body, .tooManyRequests, nil)
        let result = await client.getTransactionInfo(transactionId: "1234")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(429 == failure.statusCode)
        #expect(APIError.rateLimitExceeded == failure.apiError)
        #expect(4290000 == failure.rawApiError)
        #expect("Rate limit exceeded." == failure.errorMessage)
        #expect(failure.causedBy == nil)
        #expect(failure.retryAfter == nil)
    }

    @Test func apiTooManyRequestsWithRetryAfter() async throws {
        let body = TestingUtility.readFile("resources/models/apiTooManyRequestsException.json")
        let client = try await getAppStoreServerAPIClient(body, .tooManyRequests, nil, [("Retry-After", "1698148900000")])
        let result = await client.getTransactionInfo(transactionId: "1234")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(429 == failure.statusCode)
        #expect(APIError.rateLimitExceeded == failure.apiError)
        #expect(Date(timeIntervalSince1970: 1698148900) == failure.retryAfter)
        #expect(["1698148900000"] == failure.headers["retry-after"])
    }

    @Test func apiTooManyRequestsWithMalformedRetryAfter() async throws {
        let body = TestingUtility.readFile("resources/models/apiTooManyRequestsException.json")
        let rawRetryAfterValues = ["", " ", "not-a-number", "1698148900000.0", "+1698148900000",
                                   "-1698148900000", "1698148900000abc", "99999999999999999999",
                                   "Wed, 21 Oct 2015 07:28:00 GMT"]
        for rawRetryAfter in rawRetryAfterValues {
            let client = try await getAppStoreServerAPIClient(body, .tooManyRequests, nil, [("Retry-After", rawRetryAfter)])
            let result = await client.getTransactionInfo(transactionId: "1234")
            guard case .failure(let failure) = result else {
                Issue.record()
                return
            }
            #expect(429 == failure.statusCode)
            #expect(failure.retryAfter == nil, "Expected no retryAfter for raw value \"\(rawRetryAfter)\"")
        }
    }
    
    @Test func apiUnknownError() async throws {
        let body = TestingUtility.readFile("resources/models/apiUnknownError.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let result = await client.getTransactionInfo(transactionId: "1234")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(failure.apiError == nil)
        #expect(9990000 == failure.rawApiError)
        #expect("Testing error." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func apiErrorWithoutErrorMessage() async throws {
        let client = try await getAppStoreServerAPIClient("{\"errorCode\": 4000006}", .badRequest, nil)
        let result = await client.getTransactionInfo(transactionId: "1234")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.invalidTransactionId == failure.apiError)
        #expect(4000006 == failure.rawApiError)
        #expect(failure.errorMessage == nil)
        #expect(failure.causedBy == nil)
    }

    @Test func errorPayloadInitializer() throws {
        let errorPayload = ErrorPayload(errorCode: 4000006, errorMessage: "Invalid transaction id.")
        #expect(4000006 == errorPayload.errorCode)
        #expect("Invalid transaction id." == errorPayload.errorMessage)
        TestingUtility.confirmCodableInternallyConsistent(errorPayload)
        let emptyErrorPayload = ErrorPayload()
        #expect(emptyErrorPayload.errorCode == nil)
        #expect(emptyErrorPayload.errorMessage == nil)
    }

    @Test func apiErrorCodes() async throws {
        #expect(APIError.invalidRefundPreference == APIError(rawValue: 4000044))
        #expect(APIError.consumptionPercentageOutOfRange == APIError(rawValue: 4000207))
        #expect(APIError.undeliveredConsumptionPercentageNonZero == APIError(rawValue: 4000208))
        #expect(APIError.consumptionPercentageAutoRenewableSubscription == APIError(rawValue: 4000209))
        #expect(APIError.advancedCommerceTransactionNotSupported == APIError(rawValue: 4000210))
        #expect(APIError.invalidAssignedTransactionNotSupported == APIError(rawValue: 4000227))
        #expect(APIError.assignedSubscriptionExtensionIneligible == APIError(rawValue: 4030028))
        #expect(APIError.invalidCurrency == APIError(rawValue: 4000053))
        #expect(APIError.nullRequestInfo == APIError(rawValue: 4000079))
        #expect(APIError.repeatedRequestReferenceId == APIError(rawValue: 4000097))
        #expect(APIError.removalAllNotAllowed == APIError(rawValue: 4000168))
        #expect(APIError.freeTrialOfferMustUsePeriodCountOfOne == APIError(rawValue: 4000223))
        #expect(APIError.unauthorized == APIError(rawValue: 4010000))
        #expect(APIError.subscriptionDoesNotExist == APIError(rawValue: 4030008))
        #expect(APIError.migrationNotAllowedWhenPriceIncreaseCommunicated == APIError(rawValue: 4030027))
        #expect(APIError.productNotFound == APIError(rawValue: 4040016))
    }

    @Test func apiErrorHasOneNamePerErrorCode() async throws {
        #expect(APIError.appTransactionDoesNotExist == APIError(rawValue: 4040019))
        #expect(4040019 == APIError.appTransactionDoesNotExist.rawValue)
        #expect(APIError.transactionIdIsNotOriginalTransactionId == APIError(rawValue: 4000187))
        #expect(4000187 == APIError.transactionIdIsNotOriginalTransactionId.rawValue)
        switch APIError(rawValue: 4040019) {
        case .appTransactionDoesNotExist:
            break
        default:
            Issue.record()
        }
        switch APIError(rawValue: 4000187) {
        case .transactionIdIsNotOriginalTransactionId:
            break
        default:
            Issue.record()
        }
    }

    @Test func queryParameterWithPlusIsPercentEncoded() async throws {
        let client = try await getClientWithBody("resources/models/getRefundHistoryResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v2/refund/lookup/555555?revision=revision%2Binput%20with%26symbols%3D" == request.url)
        }

        let response = await client.getRefundHistory(anyTransactionId: "555555", revision: "revision+input with&symbols=")

        guard case .success = response else {
            Issue.record()
            return
        }
    }
    
    @Test func decodingWithUnknownEnumValue() async throws {
        let client = try await getClientWithBody("resources/models/transactionHistoryResponseWithMalformedEnvironment.json") { request, body in
        }
        
        let request = TransactionHistoryRequest(
            startDate: Date(timeIntervalSince1970: 123.455),
            endDate: Date(timeIntervalSince1970: 123.456),
            productIds: ["com.example.1", "com.example.2"],
            productTypes: [.consumable, .autoRenewable],
            sort: TransactionHistoryRequest.Order.ascending,
            subscriptionGroupIdentifiers: ["sub_group_id", "sub_group_id_2"],
            inAppOwnershipType: InAppOwnershipType.familyShared,
            revoked: false
        )
        
        let response = await client.getTransactionHistory(anyTransactionId: "1234", revision: "revision_input", transactionHistoryRequest: request, version: .v2)
        
        guard case .success(let historyResponse) = response else {
            Issue.record()
            return
        }
        #expect(historyResponse.environment == nil)
        #expect("LocalTestingxxx" == historyResponse.rawEnvironment)
    }
    
    @available(*, deprecated, message: "Covers deprecated API")
    @Test func decodingWithMalformedJson() async throws {
        let client = try await getClientWithBody("resources/models/transactionHistoryResponseWithMalformedAppAppleId.json") { request, body in
        }
        
        let request = TransactionHistoryRequest(
            startDate: Date(timeIntervalSince1970: 123.455),
            endDate: Date(timeIntervalSince1970: 123.456),
            productIds: ["com.example.1", "com.example.2"],
            productTypes: [.consumable, .autoRenewable],
            sort: TransactionHistoryRequest.Order.ascending,
            subscriptionGroupIdentifiers: ["sub_group_id", "sub_group_id_2"],
            inAppOwnershipType: InAppOwnershipType.familyShared,
            revoked: false
        )
        
        let response = await client.getTransactionHistory(anyTransactionId: "1234", revision: "revision_input", transactionHistoryRequest: request)
        
        guard case .failure(let failure) = response else {
            Issue.record()
            return
        }
        #expect(failure.statusCode == nil)
        #expect(failure.rawApiError == nil)
        #expect(failure.apiError == nil)
        #expect(failure.errorMessage == nil)
        #expect(failure.causedBy != nil)
    }
    
    @Test func xcodeEnvironmentForAppStoreServerAPIClient() {
        let key = getSigningKey()
        #expect(throws: AppStoreServerAPIClient.ConfigurationError.invalidEnvironment) {
            try AppStoreServerAPIClient(signingKey: key, keyId: "keyId", issuerId: "issuerId", bundleId: "com.example", environment: AppStoreEnvironment.xcode)
        }
    }

    @Test func setAppAccountToken() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/transactions/49571273/appAccountToken" == request.url)
            #expect(["application/json"] == request.headers["Content-Type"])
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("7389a31a-fb6d-4569-a2a6-db7d85d84813" == decodedJson["appAccountToken"] as! String)
        }
        
        let updateAppAccountTokenRequest = UpdateAppAccountTokenRequest(
            appAccountToken: UUID(uuidString: "7389a31a-fb6d-4569-a2a6-db7d85d84813")!
        )
        TestingUtility.confirmCodableInternallyConsistent(updateAppAccountTokenRequest)
        
        let response = await client.setAppAccountToken(originalTransactionId: "49571273", updateAppAccountTokenRequest: updateAppAccountTokenRequest)
        guard case .success(_) = response else {
            Issue.record()
            return
        }
    }


    @Test func invalidAppAccountTokenUUIDError() async throws {
        let body = TestingUtility.readFile("resources/models/invalidAppAccountTokenUUIDError.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let updateAppAccountTokenRequest = UpdateAppAccountTokenRequest(
            appAccountToken: UUID(uuidString: "7389a31a-fb6d-4569-a2a6-db7d85d84813")!
        )
        let result = await client.setAppAccountToken(originalTransactionId: "1234", updateAppAccountTokenRequest: updateAppAccountTokenRequest)
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.invalidAppAccountTokenUUID == failure.apiError)
        #expect(4000183 == failure.rawApiError)
        #expect("Invalid request. The app account token field must be a valid UUID." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func familySharedTransactionNotSupportedError() async throws {
        let body = TestingUtility.readFile("resources/models/familyTransactionNotSupportedError.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let updateAppAccountTokenRequest = UpdateAppAccountTokenRequest(
            appAccountToken: UUID(uuidString: "7389a31a-fb6d-4569-a2a6-db7d85d84813")!
        )
        let result = await client.setAppAccountToken(originalTransactionId: "1234", updateAppAccountTokenRequest: updateAppAccountTokenRequest)
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.familyTransactionNotSupported == failure.apiError)
        #expect(4000185 == failure.rawApiError)
        #expect("Invalid request. Family Sharing transactions aren't supported by this endpoint." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func transactionIdNotOriginalTransactionIdError() async throws {
        let body = TestingUtility.readFile("resources/models/transactionIdNotOriginalTransactionId.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let updateAppAccountTokenRequest = UpdateAppAccountTokenRequest(
            appAccountToken: UUID(uuidString: "7389a31a-fb6d-4569-a2a6-db7d85d84813")!
        )
        let result = await client.setAppAccountToken(originalTransactionId: "1234", updateAppAccountTokenRequest: updateAppAccountTokenRequest)
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.transactionIdIsNotOriginalTransactionId == failure.apiError)
        #expect(4000187 == failure.rawApiError)
        #expect("Invalid request. The transaction ID provided is not an original transaction ID." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func uploadImage() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/image/a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == request.url)
            #expect("image/png" == request.headers.first(name: "Content-Type"))
            #expect(body != nil)
            #expect(Data([1, 2, 3]) == body)
        }

        let result = await client.uploadImage(imageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!, image: Data([1, 2, 3]))
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func deleteImage() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.DELETE == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/image/a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == request.url)
        }

        let result = await client.deleteImage(imageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func getImageList() async throws {
        let client = try await getClientWithBody("resources/models/getImageListResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/image/list" == request.url)
        }

        let result = await client.getImageList()
        guard case .success(let response) = result else {
            Issue.record()
            return
        }
        #expect(1 == response.imageIdentifiers?.count)
        #expect(UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")! == response.imageIdentifiers?[0].imageIdentifier)
        #expect(ImageState.approved == response.imageIdentifiers?[0].imageState)
        #expect(ImageSize.fullSize == response.imageIdentifiers?[0].imageSize)
    }

    @Test func uploadMessage() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/message/a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("Header text" == decodedJson["header"] as! String)
            #expect("Body text" == decodedJson["body"] as! String)
        }

        let uploadMessageRequestBody = try UploadMessageRequestBody(header: "Header text", body: "Body text", image: nil, headerPosition: nil)
        let result = await client.uploadMessage(messageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!, uploadMessageRequestBody: uploadMessageRequestBody)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func uploadMessageWithImage() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/message/a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("Header text" == decodedJson["header"] as! String)
            #expect("Body text" == decodedJson["body"] as! String)
            let image = decodedJson["image"] as! [String: Any]
            #expect("b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901" == image["imageIdentifier"] as! String)
            #expect("Alt text" == image["altText"] as! String)
        }

        let image = try UploadMessageImage(imageIdentifier: UUID(uuidString: "b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901")!, altText: "Alt text")
        let uploadMessageRequestBody = try UploadMessageRequestBody(header: "Header text", body: "Body text", image: image, headerPosition: nil)
        let result = await client.uploadMessage(messageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!, uploadMessageRequestBody: uploadMessageRequestBody)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func deleteMessage() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.DELETE == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/message/a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == request.url)
        }

        let result = await client.deleteMessage(messageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func getMessageList() async throws {
        let client = try await getClientWithBody("resources/models/getMessageListResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/message/list" == request.url)
        }

        let result = await client.getMessageList()
        guard case .success(let response) = result else {
            Issue.record()
            return
        }
        #expect(1 == response.messageIdentifiers?.count)
        #expect(UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")! == response.messageIdentifiers?[0].messageIdentifier)
        #expect(MessageState.approved == response.messageIdentifiers?[0].messageState)
    }

    @Test func configureDefaultMessage() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/default/com.example.product/en-US" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == decodedJson["messageIdentifier"] as! String)
        }

        let defaultConfigurationRequest = DefaultConfigurationRequest(messageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!)
        let result = await client.configureDefaultMessage(productId: "com.example.product", locale: "en-US", defaultConfigurationRequest: defaultConfigurationRequest)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func deleteDefaultMessage() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.DELETE == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/default/com.example.product/en-US" == request.url)
        }

        let result = await client.deleteDefaultMessage(productId: "com.example.product", locale: "en-US")
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func getDefaultMessage() async throws {
        let client = try await getClientWithBody("resources/models/getDefaultMessageResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/default/com.example.product/en-US" == request.url)
        }

        let result = await client.getDefaultMessage(productId: "com.example.product", locale: "en-US")
        guard case .success(let response) = result else {
            Issue.record()
            return
        }
        #expect(UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")! == response.messageIdentifier)
        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func uploadImageWithImageSize() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/image/a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890?imageSize=FULL_SIZE" == request.url)
            #expect("image/png" == request.headers.first(name: "Content-Type"))
            #expect(body != nil)
            #expect(Data([1, 2, 3]) == body)
        }

        let result = await client.uploadImage(imageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!, image: Data([1, 2, 3]), imageSize: ImageSize.fullSize)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func configureRealtimeURL() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/realtime/url" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("https://example.com/realtime" == decodedJson["realtimeURL"] as! String)
        }

        let realtimeUrlRequest = try RealtimeUrlRequest(realtimeURL: "https://example.com/realtime")
        TestingUtility.confirmCodableInternallyConsistent(realtimeUrlRequest)
        let result = await client.configureRealtimeURL(realtimeUrlRequest: realtimeUrlRequest)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func deleteRealtimeURL() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.DELETE == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/realtime/url" == request.url)
        }

        let result = await client.deleteRealtimeURL()
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func getRealtimeURL() async throws {
        let client = try await getClientWithBody("resources/models/getRealtimeUrlResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/realtime/url" == request.url)
        }

        let result = await client.getRealtimeURL()
        guard case .success(let response) = result else {
            Issue.record()
            return
        }
        #expect("https://example.com/realtime" == response.realtimeURL)
        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func initiatePerformanceTest() async throws {
        let client = try await getClientWithBody("resources/models/performanceTestResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/performanceTest" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("70000500092808" == decodedJson["originalTransactionId"] as! String)
        }

        let performanceTestRequest = PerformanceTestRequest(originalTransactionId: "70000500092808")
        TestingUtility.confirmCodableInternallyConsistent(performanceTestRequest)
        let result = await client.initiatePerformanceTest(performanceTestRequest: performanceTestRequest)
        guard case .success(let response) = result else {
            Issue.record()
            return
        }
        #expect(10 == response.config.maxConcurrentRequests)
        #expect(100 == response.config.totalRequests)
        #expect(60000 == response.config.totalDuration)
        #expect(500 == response.config.responseTimeThreshold)
        #expect(95 == response.config.successRateThreshold)
        #expect(UUID(uuidString: "c4b87a1d-2e3f-4a5b-9c6d-7e8f9a0b1c2d") == response.requestId)
        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func getPerformanceTestResults() async throws {
        let client = try await getClientWithBody("resources/models/performanceTestResultResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/performanceTest/result/c4b87a1d-2e3f-4a5b-9c6d-7e8f9a0b1c2d" == request.url)
        }

        let result = await client.getPerformanceTestResults(requestId: UUID(uuidString: "C4B87A1D-2E3F-4A5B-9C6D-7E8F9A0B1C2D")!)
        guard case .success(let response) = result else {
            Issue.record()
            return
        }
        #expect(10 == response.config.maxConcurrentRequests)
        #expect(100 == response.config.totalRequests)
        #expect(60000 == response.config.totalDuration)
        #expect(500 == response.config.responseTimeThreshold)
        #expect(95 == response.config.successRateThreshold)
        #expect("https://example.com/retention" == response.target)
        #expect(PerformanceTestStatus.pass == response.result)
        #expect("PASS" == response.rawResult)
        #expect(98 == response.successRate)
        #expect(0 == response.numPending)
        #expect(120 == response.responseTimes.average)
        #expect(100 == response.responseTimes.p50)
        #expect(200 == response.responseTimes.p90)
        #expect(250 == response.responseTimes.p95)
        #expect(400 == response.responseTimes.p99)
        #expect([SendAttemptResult.timedOut: Int32(1), SendAttemptResult.noResponse: Int32(1)] == response.failures)
        #expect(["TIMED_OUT": Int32(1), "NO_RESPONSE": Int32(1)] == response.rawFailures)
        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func getPerformanceTestResultsWithoutRequiredFieldFails() async throws {
        var body = TestingUtility.readJsonObject("resources/models/performanceTestResultResponse.json")
        body.removeValue(forKey: "result")
        let client = try await getAppStoreServerAPIClient(String(decoding: try JSONSerialization.data(withJSONObject: body), as: UTF8.self)) { request, body in
            #expect(.GET == request.method)
        }

        let result = await client.getPerformanceTestResults(requestId: UUID(uuidString: "C4B87A1D-2E3F-4A5B-9C6D-7E8F9A0B1C2D")!)
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(failure.statusCode == nil)
        #expect(failure.apiError == nil)
        guard case DecodingError.keyNotFound(let key, _) = failure.causedBy! else {
            Issue.record()
            return
        }
        #expect("result" == key.stringValue)
    }

    @Test func uploadMessageWithBulletPoints() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.PUT == request.method)
            #expect("https://local-testing-base-url/inApps/v1/messaging/message/a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == request.url)
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("Header text" == decodedJson["header"] as! String)
            #expect("Body text" == decodedJson["body"] as! String)
            #expect("ABOVE_IMAGE" == decodedJson["headerPosition"] as! String)
            let image = decodedJson["image"] as! [String: Any]
            #expect("b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901" == image["imageIdentifier"] as! String)
            #expect("Alt text" == image["altText"] as! String)
            let bulletPoints = decodedJson["bulletPoints"] as! [[String: Any]]
            #expect(1 == bulletPoints.count)
            #expect("Bullet text" == bulletPoints[0]["text"] as! String)
            #expect("c3d4e5f6-a7b8-9012-c3d4-e5f6a7b89012" == bulletPoints[0]["imageIdentifier"] as! String)
            #expect("Bullet alt text" == bulletPoints[0]["altText"] as! String)
        }

        let image = try UploadMessageImage(imageIdentifier: UUID(uuidString: "b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901")!, altText: "Alt text")
        let bulletPoint = try BulletPoint(altText: "Bullet alt text", imageIdentifier: UUID(uuidString: "c3d4e5f6-a7b8-9012-c3d4-e5f6a7b89012")!, text: "Bullet text")
        let uploadMessageRequestBody = try UploadMessageRequestBody(header: "Header text", body: "Body text", image: image, bulletPoints: [bulletPoint], headerPosition: HeaderPosition.aboveImage)
        TestingUtility.confirmCodableInternallyConsistent(uploadMessageRequestBody)
        let result = await client.uploadMessage(messageIdentifier: UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!, uploadMessageRequestBody: uploadMessageRequestBody)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func getAppTransactionInfo() async throws {
         let client = try await getClientWithBody("resources/models/appTransactionInfoResponse.json") { request, body in
             #expect(.GET == request.method)
             #expect("https://local-testing-base-url/inApps/v1/transactions/appTransactions/1234" == request.url)
             #expect(request.body == nil)
         }

         let response = await client.getAppTransactionInfo(anyTransactionId: "1234")

         guard case .success(let appTransactionInfoResponse) = response else {
             Issue.record()
             return
         }
         #expect("signed_app_transaction_info_value" == appTransactionInfoResponse.signedAppTransactionInfo)
         TestingUtility.confirmCodableInternallyConsistent(appTransactionInfoResponse)
     }

     @Test func getAppTransactionInfoInvalidTransactionId() async throws {
         let body = TestingUtility.readFile("resources/models/invalidTransactionIdError.json")
         let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
         let result = await client.getAppTransactionInfo(anyTransactionId: "invalid_id")
         guard case .failure(let failure) = result else {
             Issue.record()
             return
         }
         #expect(400 == failure.statusCode)
         #expect(APIError.invalidTransactionId == failure.apiError)
         #expect(4000006 == failure.rawApiError)
         #expect("Invalid transaction id." == failure.errorMessage)
         #expect(failure.causedBy == nil)
     }

     @Test func getAppTransactionInfoTransactionIdNotFound() async throws {
         let body = TestingUtility.readFile("resources/models/transactionIdNotFoundError.json")
         let client = try await getAppStoreServerAPIClient(body, .notFound, nil)
         let result = await client.getAppTransactionInfo(anyTransactionId: "not_found_id")
         guard case .failure(let failure) = result else {
             Issue.record()
             return
         }
         #expect(404 == failure.statusCode)
         #expect(APIError.transactionIdNotFound == failure.apiError)
         #expect(4040010 == failure.rawApiError)
         #expect("Transaction id not found." == failure.errorMessage)
         #expect(failure.causedBy == nil)
     }

     @Test func getAppTransactionInfoAppTransactionDoesNotExist() async throws {
         let body = TestingUtility.readFile("resources/models/appTransactionDoesNotExistError.json")
         let client = try await getAppStoreServerAPIClient(body, .notFound, nil)
         let result = await client.getAppTransactionInfo(anyTransactionId: "no_app_transaction")
         guard case .failure(let failure) = result else {
             Issue.record()
             return
         }
         #expect(404 == failure.statusCode)
         #expect(APIError.appTransactionDoesNotExist == failure.apiError)
         #expect(4040019 == failure.rawApiError)
         #expect("No AppTransaction exists for the customer." == failure.errorMessage)
         #expect(failure.causedBy == nil)
     }

    @Test func finishTransaction() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/inApps/v1/transactions/1234/finish" == request.url)
            #expect(request.body == nil)
        }

        let response = await client.finishTransaction(transactionId: "1234")
        guard case .success(_) = response else {
            Issue.record()
            return
        }
    }

    @Test func changeSubscriptionPriceV1() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceSubscriptionPriceChangeResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v1/subscription/changePrice/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("7c80bb86-f892-4b21-a919-1357811d6c4f" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect("USD" == decodedJson["currency"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
            let item = (decodedJson["items"] as! [[String: Any]])[0]
            #expect("AD_FREE_1M" == item["SKU"] as! String)
            #expect(12990 == item["price"] as! Int)
            #expect(["ADVANCED_FEATURES_1M"] == item["dependentSKUs"] as! [String])
        }

        let subscriptionPriceChangeRequest = try AdvancedCommerceSubscriptionPriceChangeRequestV1(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "7c80bb86-f892-4b21-a919-1357811d6c4f")!),
            items: [try AdvancedCommerceSubscriptionPriceChangeItemV1(sku: "AD_FREE_1M", dependentSKUs: ["ADVANCED_FEATURES_1M"], price: 12990)],
            currency: "USD",
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionPriceChangeRequest)

        let response = await client.changeSubscriptionPriceV1(transactionId: "4124214", subscriptionPriceChangeRequest: subscriptionPriceChangeRequest)

        guard case .success(let priceChangeResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_renewal_info" == priceChangeResponse.signedRenewalInfo)
        #expect("signed_transaction_info" == priceChangeResponse.signedTransactionInfo)
    }

    @Test func cancelSubscription() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceSubscriptionCancelResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v1/subscription/cancel/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
        }

        let subscriptionCancelRequest = AdvancedCommerceSubscriptionCancelRequest(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionCancelRequest)

        let response = await client.cancelSubscription(transactionId: "4124214", subscriptionCancelRequest: subscriptionCancelRequest)

        guard case .success(let cancelResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_renewal_info" == cancelResponse.signedRenewalInfo)
        #expect("signed_transaction_info" == cancelResponse.signedTransactionInfo)
        #expect([AdvancedCommerceBundleTransaction(signedRenewalInfo: "signed_renewal_info_1", signedTransactionInfo: "signed_transaction_info_1")] == cancelResponse.transactions)
    }

    @Test func cancelSubscriptionNotEligibleError() async throws {
        let body = TestingUtility.readFile("resources/models/subscriptionNotEligibleError.json")
        let client = try await getAppStoreServerAPIClient(body, .forbidden, nil)
        let subscriptionCancelRequest = AdvancedCommerceSubscriptionCancelRequest(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            storefront: "USA"
        )
        let result = await client.cancelSubscription(transactionId: "4124214", subscriptionCancelRequest: subscriptionCancelRequest)
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(403 == failure.statusCode)
        #expect(APIError.subscriptionNotEligible == failure.apiError)
        #expect(4030010 == failure.rawApiError)
        #expect("The subscription isn't eligible for the requested changes." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func revokeSubscription() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceSubscriptionRevokeResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v1/subscription/revoke/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect("UNINTENDED_PURCHASE" == decodedJson["refundReason"] as! String)
            #expect(true == decodedJson["refundRiskingPreference"] as! Bool)
            #expect("PRORATED" == decodedJson["refundType"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
        }

        let subscriptionRevokeRequest = try AdvancedCommerceSubscriptionRevokeRequest(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            refundReason: AdvancedCommerceRefundReason.unintendedPurchase,
            refundRiskingPreference: true,
            refundType: AdvancedCommerceRefundType.prorated,
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionRevokeRequest)

        let response = await client.revokeSubscription(transactionId: "4124214", subscriptionRevokeRequest: subscriptionRevokeRequest)

        guard case .success(let revokeResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_renewal_info" == revokeResponse.signedRenewalInfo)
        #expect("signed_transaction_info" == revokeResponse.signedTransactionInfo)
        #expect([AdvancedCommerceBundleTransaction(signedRenewalInfo: "signed_renewal_info_1", signedTransactionInfo: "signed_transaction_info_1")] == revokeResponse.transactions)
    }

    @Test func requestTransactionRefundV1() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceRequestRefundResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v1/transaction/requestRefund/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect(true == decodedJson["refundRiskingPreference"] as! Bool)
            #expect("USD" == decodedJson["currency"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
            let item = (decodedJson["items"] as! [[String: Any]])[0]
            #expect("AD_FREE_1M" == item["SKU"] as! String)
            #expect("UNSATISFIED_WITH_PURCHASE" == item["refundReason"] as! String)
            #expect("FULL" == item["refundType"] as! String)
            #expect(true == item["revoke"] as! Bool)
        }

        let requestRefundRequest = try AdvancedCommerceRequestRefundRequestV1(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            items: [try AdvancedCommerceRequestRefundItem(sku: "AD_FREE_1M", refundReason: AdvancedCommerceRefundReason.unsatisfiedWithPurchase, refundType: AdvancedCommerceRefundType.full, revoke: true)],
            refundRiskingPreference: true,
            currency: "USD",
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(requestRefundRequest)

        let response = await client.requestTransactionRefundV1(transactionId: "4124214", requestRefundRequest: requestRefundRequest)

        guard case .success(let requestRefundResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_transaction_info_value" == requestRefundResponse.signedTransactionInfo)
    }

    @Test func changeSubscriptionMetadataV1() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceSubscriptionChangeMetadataResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v1/subscription/changeMetadata/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            let descriptors = decodedJson["descriptors"] as! [String: Any]
            #expect("NEXT_BILL_CYCLE" == descriptors["effective"] as! String)
            #expect("Remove ads and unlock advanced features." == descriptors["description"] as! String)
            #expect("Ad-free package" == descriptors["displayName"] as! String)
            let item = (decodedJson["items"] as! [[String: Any]])[0]
            #expect("AD_FREE_1M" == item["currentSKU"] as! String)
            #expect("NEXT_BILL_CYCLE" == item["effective"] as! String)
            #expect("AD_FREE_1M_V2" == item["SKU"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
            #expect("C003-00-1" == decodedJson["taxCode"] as! String)
        }

        let subscriptionChangeMetadataRequest = AdvancedCommerceSubscriptionChangeMetadataRequestV1(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            descriptors: try AdvancedCommerceSubscriptionChangeMetadataDescriptors(effective: AdvancedCommerceEffective.nextBillCycle, description: "Remove ads and unlock advanced features.", displayName: "Ad-free package"),
            items: [try AdvancedCommerceSubscriptionChangeMetadataItemV1(currentSku: "AD_FREE_1M", effective: AdvancedCommerceEffective.nextBillCycle, sku: "AD_FREE_1M_V2")],
            storefront: "USA",
            taxCode: "C003-00-1"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionChangeMetadataRequest)

        let response = await client.changeSubscriptionMetadataV1(transactionId: "4124214", subscriptionChangeMetadataRequest: subscriptionChangeMetadataRequest)

        guard case .success(let changeMetadataResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_renewal_info" == changeMetadataResponse.signedRenewalInfo)
        #expect("signed_transaction_info" == changeMetadataResponse.signedTransactionInfo)
    }

    @Test func migrateSubscriptionToAdvancedCommerceAPIV1() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceSubscriptionMigrateResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v1/subscription/migrate/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            let descriptors = decodedJson["descriptors"] as! [String: Any]
            #expect("Remove ads and unlock advanced features." == descriptors["description"] as! String)
            #expect("Ad-free package" == descriptors["displayName"] as! String)
            let item = (decodedJson["items"] as! [[String: Any]])[0]
            #expect("AD_FREE_1M" == item["SKU"] as! String)
            #expect("Remove ads for the service." == item["description"] as! String)
            #expect("Ad-free monthly plan" == item["displayName"] as! String)
            #expect("com.example.base" == decodedJson["targetProductId"] as! String)
            #expect("C003-00-1" == decodedJson["taxCode"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
        }

        let subscriptionMigrateRequest = try AdvancedCommerceSubscriptionMigrateRequestV1(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            descriptors: try AdvancedCommerceSubscriptionMigrateDescriptors(description: "Remove ads and unlock advanced features.", displayName: "Ad-free package"),
            items: [try AdvancedCommerceSubscriptionMigrateItemV1(sku: "AD_FREE_1M", description: "Remove ads for the service.", displayName: "Ad-free monthly plan")],
            targetProductId: "com.example.base",
            taxCode: "C003-00-1",
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionMigrateRequest)

        let response = await client.migrateSubscriptionToAdvancedCommerceAPIV1(transactionId: "4124214", subscriptionMigrateRequest: subscriptionMigrateRequest)

        guard case .success(let migrateResponse) = response else {
            Issue.record()
            return
        }
        #expect("signed_renewal_info_value" == migrateResponse.signedRenewalInfo)
        #expect("signed_transaction_info_value" == migrateResponse.signedTransactionInfo)
    }

    private func assertTransactionsResponse(_ response: APIResult<AdvancedCommerceTransactionsResponse>, sourceLocation: SourceLocation = #_sourceLocation) {
        guard case .success(let transactionsResponse) = response else {
            Issue.record(sourceLocation: sourceLocation)
            return
        }
        #expect("signed_transaction_info" == transactionsResponse.signedTransactionInfo, sourceLocation: sourceLocation)
        #expect("signed_renewal_info" == transactionsResponse.signedRenewalInfo, sourceLocation: sourceLocation)
        #expect([
            AdvancedCommerceTransaction(signedTransactionInfo: "signed_transaction_info_1", signedRenewalInfo: "signed_renewal_info_1"),
            AdvancedCommerceTransaction(signedTransactionInfo: "signed_transaction_info_2"),
        ] == transactionsResponse.transactions, sourceLocation: sourceLocation)
    }

    @Test func changeSubscriptionPrice() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceTransactionsResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v2/subscription/changePrice/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("7c80bb86-f892-4b21-a919-1357811d6c4f" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect("USD" == decodedJson["currency"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
            let items = decodedJson["items"] as! [[String: Any]]
            #expect(1 == items.count)
            #expect("AD_FREE_1M" == items[0]["SKU"] as! String)
            #expect(12990 == items[0]["price"] as! Int)
            let seatPriceTiers = items[0]["seatPriceTiers"] as! [[String: Any]]
            #expect(2 == seatPriceTiers.count)
            #expect(5 == seatPriceTiers[0]["maximumSeatQuantity"] as! Int)
            #expect(12990 == seatPriceTiers[0]["price"] as! Int)
            #expect(seatPriceTiers[1]["maximumSeatQuantity"] == nil)
            #expect(9990 == seatPriceTiers[1]["price"] as! Int)
        }

        let subscriptionPriceChangeRequest = try AdvancedCommerceSubscriptionPriceChangeRequest(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "7c80bb86-f892-4b21-a919-1357811d6c4f")!),
            items: [try AdvancedCommerceSubscriptionPriceChangeItem(sku: "AD_FREE_1M", price: 12990, seatPriceTiers: [try AdvancedCommerceSeatPriceTier(price: 12990, maximumSeatQuantity: 5), try AdvancedCommerceSeatPriceTier(price: 9990)])],
            currency: "USD",
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionPriceChangeRequest)

        let response = await client.changeSubscriptionPrice(transactionId: "4124214", subscriptionPriceChangeRequest: subscriptionPriceChangeRequest)

        assertTransactionsResponse(response)
    }

    @Test func requestTransactionRefund() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceTransactionsResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v2/transaction/requestRefund/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect(true == decodedJson["refundRiskingPreference"] as! Bool)
            #expect("USD" == decodedJson["currency"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
            #expect(decodedJson["items"] == nil)
            let refundItem = decodedJson["refundItem"] as! [String: Any]
            #expect("AD_FREE_1M" == refundItem["SKU"] as! String)
            #expect("UNSATISFIED_WITH_PURCHASE" == refundItem["refundReason"] as! String)
            #expect("CUSTOM" == refundItem["refundType"] as! String)
            #expect(false == refundItem["revoke"] as! Bool)
            #expect(500 == refundItem["refundAmount"] as! Int)
        }

        let requestRefundRequest = AdvancedCommerceRequestRefundRequest(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            refundItem: try AdvancedCommerceRefundItem(sku: "AD_FREE_1M", refundReason: AdvancedCommerceRefundReason.unsatisfiedWithPurchase, refundType: AdvancedCommerceRefundType.custom, revoke: false, refundAmount: 500),
            currency: "USD",
            refundRiskingPreference: true,
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(requestRefundRequest)

        let response = await client.requestTransactionRefund(transactionId: "4124214", requestRefundRequest: requestRefundRequest)

        assertTransactionsResponse(response)
    }

    @Test func changeSubscriptionMetadata() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceTransactionsResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v2/subscription/changeMetadata/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect("NEXT_BILL_CYCLE" == decodedJson["effective"] as! String)
            #expect("Ad-free package" == decodedJson["displayName"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
            #expect(decodedJson["descriptors"] == nil)
            let item = (decodedJson["items"] as! [[String: Any]])[0]
            #expect("AD_FREE_1M" == item["currentSKU"] as! String)
            #expect("AD_FREE_1M_V2" == item["SKU"] as! String)
            #expect("C003-00-1" == item["taxCode"] as! String)
            #expect(item["effective"] == nil)
            let bundleItem = (item["bundleItems"] as! [[String: Any]])[0]
            #expect("NEWS_1M" == bundleItem["currentSKU"] as! String)
            #expect("News" == bundleItem["displayName"] as! String)
            let partner = (item["partners"] as! [[String: Any]])[0]
            #expect("partnerId" == partner["id"] as! String)
            #expect("Partner" == partner["name"] as! String)
        }

        let subscriptionChangeMetadataRequest = try AdvancedCommerceSubscriptionChangeMetadataRequest(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            effective: AdvancedCommerceEffective.nextBillCycle,
            displayName: "Ad-free package",
            items: [try AdvancedCommerceSubscriptionChangeMetadataItem(
                currentSku: "AD_FREE_1M",
                sku: "AD_FREE_1M_V2",
                bundleItems: [try AdvancedCommerceChangeMetadataBundleItem(currentSku: "NEWS_1M", displayName: "News")],
                partners: [AdvancedCommercePartner(id: "partnerId", name: "Partner")],
                taxCode: "C003-00-1"
            )],
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionChangeMetadataRequest)

        let response = await client.changeSubscriptionMetadata(transactionId: "4124214", subscriptionChangeMetadataRequest: subscriptionChangeMetadataRequest)

        assertTransactionsResponse(response)
    }

    @Test func migrateSubscriptionToAdvancedCommerceAPI() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceTransactionsResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v2/subscription/migrate/4124214" == request.url)

            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("932c6903-0ab8-4469-9f21-015f6fab013c" == (decodedJson["requestInfo"] as! [String: Any])["requestReferenceId"] as! String)
            #expect("Remove ads and unlock advanced features." == decodedJson["description"] as! String)
            #expect("Ad-free package" == decodedJson["displayName"] as! String)
            #expect(decodedJson["descriptors"] == nil)
            let item = (decodedJson["items"] as! [[String: Any]])[0]
            #expect("BUNDLE_1M" == item["SKU"] as! String)
            #expect("News and sports." == item["description"] as! String)
            #expect("Bundle" == item["displayName"] as! String)
            let bundleItems = item["bundleItems"] as! [[String: Any]]
            #expect(["NEWS_1M", "SPORTS_1M"] == bundleItems.map { $0["SKU"] as! String })
            #expect(4990 == bundleItems[0]["price"] as! Int)
            #expect(1234567890 == bundleItems[0]["appAppleId"] as! Int)
            #expect("com.example.news" == bundleItems[0]["appleProductId"] as! String)
            let renewalItem = (decodedJson["renewalItems"] as! [[String: Any]])[0]
            #expect("BUNDLE_1M" == renewalItem["SKU"] as! String)
            #expect("com.example.base" == decodedJson["targetProductId"] as! String)
            #expect("C003-00-1" == decodedJson["taxCode"] as! String)
            #expect("USA" == decodedJson["storefront"] as! String)
        }

        let bundleItems = [
            try AdvancedCommerceMigrateBundleItem(sku: "NEWS_1M", description: "Daily news.", displayName: "News", price: 4990, appAppleId: 1234567890, appleProductId: "com.example.news"),
            try AdvancedCommerceMigrateBundleItem(sku: "SPORTS_1M", description: "Live sports.", displayName: "Sports", price: 5990),
        ]
        let item = try AdvancedCommerceSubscriptionMigrateItem(sku: "BUNDLE_1M", description: "News and sports.", displayName: "Bundle", bundleItems: bundleItems)
        let subscriptionMigrateRequest = try AdvancedCommerceSubscriptionMigrateRequest(
            requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "932c6903-0ab8-4469-9f21-015f6fab013c")!),
            items: [item],
            targetProductId: "com.example.base",
            taxCode: "C003-00-1",
            description: "Remove ads and unlock advanced features.",
            displayName: "Ad-free package",
            renewalItems: [item],
            storefront: "USA"
        )

        TestingUtility.confirmCodableInternallyConsistent(subscriptionMigrateRequest)

        let response = await client.migrateSubscriptionToAdvancedCommerceAPI(transactionId: "4124214", subscriptionMigrateRequest: subscriptionMigrateRequest)

        assertTransactionsResponse(response)
    }

    @Test func getBundleItemsDetails() async throws {
        let client = try await getClientWithBody("resources/models/advancedCommerceBundleItemsDetailsResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/advancedCommerce/v2/bundleItems/details/4124214" == request.url)
            #expect(request.body == nil)
        }

        let response = await client.getBundleItemsDetails(transactionId: "4124214")

        guard case .success(let bundleItemsDetailsResponse) = response else {
            Issue.record()
            return
        }
        #expect(1 == bundleItemsDetailsResponse.items.count)
        let item = bundleItemsDetailsResponse.items[0]
        #expect("BUNDLE_1M" == item.sku)
        #expect(item.isUnbundleable)
        #expect(["NEWS_1M", "SPORTS_1M"] == item.bundleItems.map { $0.sku })
        #expect(4990 == item.bundleItems[0].price)
        #expect("C003-00-1" == item.bundleItems[0].taxCode)
        #expect(1234567890 == item.bundleItems[0].appAppleId)
        #expect("com.example.news" == item.bundleItems[0].appleProductId)
        #expect(item.bundleItems[1].appAppleId == nil)
    }

    @Test func getCustomerGroups() async throws {
        let client = try await getClientWithBody("resources/models/getCustomerGroupsResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/groups/v1/currentGroups/1234" == request.url)
            #expect(request.body == nil)
        }

        let response = await client.getCustomerGroups(anyTransactionId: "1234")

        guard case .success(let customerGroupsResponse) = response else {
            Issue.record()
            return
        }
        let expectedGroups = [
            GroupEntry(
                groupId: "900000000000000000",
                groupType: GroupType.organization,
                roles: [
                    RoleEntry(productId: "example.productId.one", role: Role.admin),
                    RoleEntry(productId: "example.productId.two", role: Role.none)
                ]
            ),
            GroupEntry(
                groupId: "900000000000000001",
                groupType: GroupType.consumer
            )
        ]
        #expect(expectedGroups == customerGroupsResponse.groups)
        let organizationGroup = customerGroupsResponse.groups![0]
        #expect(GroupType.organization == organizationGroup.groupType)
        #expect("ORGANIZATION" == organizationGroup.rawGroupType)
        #expect(Role.admin == organizationGroup.roles![0].role)
        #expect("ADMIN" == organizationGroup.roles![0].rawRole)
        #expect(Role.none == organizationGroup.roles![1].role)
        #expect("NONE" == organizationGroup.roles![1].rawRole)
        let consumerGroup = customerGroupsResponse.groups![1]
        #expect(GroupType.consumer == consumerGroup.groupType)
        #expect("CONSUMER" == consumerGroup.rawGroupType)
        #expect(consumerGroup.roles == nil)
        TestingUtility.confirmCodableInternallyConsistent(customerGroupsResponse)
    }

    @Test func getCustomerGroupsWithUnknownValues() async throws {
        let client = try await getClientWithBody("resources/models/getCustomerGroupsResponseWithUnknownValues.json") { request, body in
        }

        let response = await client.getCustomerGroups(anyTransactionId: "1234")

        guard case .success(let customerGroupsResponse) = response else {
            Issue.record()
            return
        }
        #expect(1 == customerGroupsResponse.groups?.count)
        let group = customerGroupsResponse.groups![0]
        #expect("900000000000000002" == group.groupId)
        #expect(group.groupType == nil)
        #expect("UNKNOWN_GROUP_TYPE" == group.rawGroupType)
        #expect(1 == group.roles?.count)
        let role = group.roles![0]
        #expect("example.productId.three" == role.productId)
        #expect(role.role == nil)
        #expect("UNKNOWN_ROLE" == role.rawRole)
        TestingUtility.confirmCodableInternallyConsistent(customerGroupsResponse)

        var updatedGroup = group
        updatedGroup.groupType = GroupType.consumer
        #expect("CONSUMER" == updatedGroup.rawGroupType)
        var updatedRole = role
        updatedRole.role = Role.admin
        #expect("ADMIN" == updatedRole.rawRole)
    }

    @Test func getCustomerGroupsInvalidTransactionId() async throws {
        let body = TestingUtility.readFile("resources/models/invalidTransactionIdError.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let result = await client.getCustomerGroups(anyTransactionId: "invalid_id")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.invalidTransactionId == failure.apiError)
        #expect(4000006 == failure.rawApiError)
        #expect("Invalid transaction id." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func getCustomerGroupsTransactionIdNotFound() async throws {
        let body = TestingUtility.readFile("resources/models/transactionIdNotFoundError.json")
        let client = try await getAppStoreServerAPIClient(body, .notFound, nil)
        let result = await client.getCustomerGroups(anyTransactionId: "not_found_id")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(404 == failure.statusCode)
        #expect(APIError.transactionIdNotFound == failure.apiError)
        #expect(4040010 == failure.rawApiError)
        #expect("Transaction id not found." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func getSeatInfo() async throws {
        let client = try await getClientWithBody("resources/models/getSeatInfoResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/groups/v1/transactions/1234/seats" == request.url)
            #expect(request.body == nil)
        }

        let response = await client.getSeatInfo(originalTransactionId: "1234")

        guard case .success(let seatInfoResponse) = response else {
            Issue.record()
            return
        }
        #expect(6 == seatInfoResponse.totalSeatCount)
        #expect(2 == seatInfoResponse.availableSeatCount)
        #expect([UUID(uuidString: "8b2c4c4b-3a6f-4e1b-9d8e-6f0a1b2c3d4e")!, UUID(uuidString: "1f0e2d3c-4b5a-4968-8776-655443322110")!] == seatInfoResponse.assignedSeatClaimIds)
        TestingUtility.confirmCodableInternallyConsistent(seatInfoResponse)
    }

    @Test func claimSeat() async throws {
        let client = try await getClientWithBody("resources/models/claimSeatResponse.json") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/groups/v1/transactions/1234/seats" == request.url)
            #expect(["application/json"] == request.headers["Content-Type"])
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("claim-request-1" == decodedJson["requestIdentifier"] as! String)
            #expect("71134" == decodedJson["appTransactionId"] as! String)
        }

        let claimSeatRequest = try ClaimSeatRequest(requestIdentifier: "claim-request-1", appTransactionId: "71134")
        let response = await client.claimSeat(originalTransactionId: "1234", claimSeatRequest: claimSeatRequest)

        guard case .success(let claimSeatResponse) = response else {
            Issue.record()
            return
        }
        #expect(UUID(uuidString: "8b2c4c4b-3a6f-4e1b-9d8e-6f0a1b2c3d4e")! == claimSeatResponse.seatClaimId)
        TestingUtility.confirmCodableInternallyConsistent(claimSeatResponse)
    }

    @Test func claimSeatRequestIdentifierTooLong() throws {
        #expect(throws: (any Error).self) { try ClaimSeatRequest(requestIdentifier: String(repeating: "a", count: 129)) }
        #expect(throws: Never.self) { try ClaimSeatRequest(requestIdentifier: String(repeating: "a", count: 128)) }
    }

    @Test func unclaimSeat() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.DELETE == request.method)
            #expect("https://local-testing-base-url/groups/v1/transactions/1234/seats/8b2c4c4b-3a6f-4e1b-9d8e-6f0a1b2c3d4e" == request.url)
            #expect(request.body == nil)
        }

        let result = await client.unclaimSeat(originalTransactionId: "1234", seatClaimId: UUID(uuidString: "8B2C4C4B-3A6F-4E1B-9D8E-6F0A1B2C3D4E")!)
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func associateSeat() async throws {
        let client = try await getAppStoreServerAPIClient("") { request, body in
            #expect(.POST == request.method)
            #expect("https://local-testing-base-url/groups/v1/transactions/1234/seats/8b2c4c4b-3a6f-4e1b-9d8e-6f0a1b2c3d4e/associate" == request.url)
            #expect(["application/json"] == request.headers["Content-Type"])
            let decodedJson = try! JSONSerialization.jsonObject(with: body!) as! [String: Any]
            #expect("71134" == decodedJson["appTransactionId"] as! String)
        }

        let result = await client.associateSeat(originalTransactionId: "1234", seatClaimId: UUID(uuidString: "8b2c4c4b-3a6f-4e1b-9d8e-6f0a1b2c3d4e")!, associateSeatRequest: AssociateSeatRequest(appTransactionId: "71134"))
        guard case .success = result else {
            Issue.record()
            return
        }
    }

    @Test func claimSeatNoAvailableSeats() async throws {
        let body = "{\"errorCode\": 4000251, \"errorMessage\": \"Invalid request. No available seats to claim on this subscription.\"}"
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let result = await client.claimSeat(originalTransactionId: "1234", claimSeatRequest: try ClaimSeatRequest(requestIdentifier: "claim-request-1"))
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.noAvailableSeats == failure.apiError)
        #expect(4000251 == failure.rawApiError)
        #expect("Invalid request. No available seats to claim on this subscription." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func getGroupMembers() async throws {
        let client = try await getClientWithBody("resources/models/getGroupMembersResponse.json") { request, body in
            #expect(.GET == request.method)
            let urlComponents = URLComponents(string: request.url)
            #expect("/groups/v1/group/900000000000000000" == urlComponents?.path)
            let params: [String: [String]] = (urlComponents?.queryItems?.reduce(into: [String:[String]](), { dict, item in
                dict[item.name, default: []].append(item.value!)
            }))!
            #expect(["pagination_token_input"] == params["paginationToken"])
            #expect(["50"] == params["limit"])
            #expect(2 == params.count)
            #expect(request.body == nil)
        }

        let response = await client.getGroupMembers(groupId: "900000000000000000", paginationToken: "pagination_token_input", limit: 50)

        guard case .success(let groupMembersResponse) = response else {
            Issue.record()
            return
        }
        let expectedMembers = [
            GroupMemberEntry(appTransactionId: "700000000000000000"),
            GroupMemberEntry(appTransactionId: "700000000000000001")
        ]
        #expect(expectedMembers == groupMembersResponse.members)
        #expect("pagination_token_output" == groupMembersResponse.paginationToken)
        #expect(true == groupMembersResponse.hasMore)
        TestingUtility.confirmCodableInternallyConsistent(groupMembersResponse)
    }

    @Test func getGroupMembersWithoutOptionalParameters() async throws {
        let client = try await getClientWithBody("resources/models/getGroupMembersResponse.json") { request, body in
            #expect(.GET == request.method)
            #expect("https://local-testing-base-url/groups/v1/group/900000000000000000" == request.url)
            #expect(request.body == nil)
        }

        let response = await client.getGroupMembers(groupId: "900000000000000000")

        guard case .success(let groupMembersResponse) = response else {
            Issue.record()
            return
        }
        #expect(2 == groupMembersResponse.members?.count)
    }

    @Test func getGroupMembersInvalidGroupId() async throws {
        let body = TestingUtility.readFile("resources/models/invalidGroupIdError.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let result = await client.getGroupMembers(groupId: "invalid_group_id")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.invalidGroupId == failure.apiError)
        #expect(4000225 == failure.rawApiError)
        #expect("Invalid request. The group ID is invalid." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func getGroupMembersInvalidLimit() async throws {
        let body = TestingUtility.readFile("resources/models/invalidLimitError.json")
        let client = try await getAppStoreServerAPIClient(body, .badRequest, nil)
        let result = await client.getGroupMembers(groupId: "900000000000000000", limit: 101)
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(400 == failure.statusCode)
        #expect(APIError.invalidLimit == failure.apiError)
        #expect(4000004 == failure.rawApiError)
        #expect("Invalid request limit." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    @Test func getGroupMembersGroupNotFound() async throws {
        let body = TestingUtility.readFile("resources/models/groupNotFoundError.json")
        let client = try await getAppStoreServerAPIClient(body, .notFound, nil)
        let result = await client.getGroupMembers(groupId: "900000000000000009")
        guard case .failure(let failure) = result else {
            Issue.record()
            return
        }
        #expect(404 == failure.statusCode)
        #expect(APIError.groupNotFound == failure.apiError)
        #expect(4040022 == failure.rawApiError)
        #expect("Group not found." == failure.errorMessage)
        #expect(failure.causedBy == nil)
    }

    public func getClientWithBody(_ path: String, _ requestVerifier: @escaping RequestVerifier) async throws -> AppStoreServerAPIClient {
        let body = TestingUtility.readFile(path)
        return try await getAppStoreServerAPIClient(body, requestVerifier)
    }

    private func getAppStoreServerAPIClient(_ body: String, _ requestVerifier: @escaping RequestVerifier) async throws -> AppStoreServerAPIClient {
        return try await getAppStoreServerAPIClient(body, .ok, requestVerifier)
    }

    private func getAppStoreServerAPIClient(_ body: String, _ status: HTTPResponseStatus, _ requestVerifier: RequestVerifier?) async throws -> AppStoreServerAPIClient {
        return try await getAppStoreServerAPIClient(body, status, requestVerifier, [])
    }

    private func getAppStoreServerAPIClient(_ body: String, _ status: HTTPResponseStatus, _ requestVerifier: RequestVerifier?, _ responseHeaders: [(String, String)]) async throws -> AppStoreServerAPIClient {
        let key = getSigningKey()
        let client = try AppStoreServerAPIClient(signingKey: key, keyId: "keyId", issuerId: "issuerId", bundleId: "com.example", environment: AppStoreEnvironment.localTesting)
        await client.setExecuteRequestOverride { request, requestBody in
            try requestVerifier.map { try $0(request, requestBody) }
            let headers = [("Content-Type", "application/json")] + responseHeaders
            let bufferedBody = HTTPClientResponse.Body.bytes(.init(string: body))
            return HTTPClientResponse(version: .http1_1, status: status, headers: HTTPHeaders(headers), body: bufferedBody)
        }
        return client
    }

    private func getSigningKey() -> String {
        return TestingUtility.readFile("resources/certs/testSigningKey.p8")
    }
}

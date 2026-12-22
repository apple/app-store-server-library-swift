// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

struct RetentionMessagingModelsTests {

    private let messageIdentifier = UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!
    private let imageIdentifier = UUID(uuidString: "b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901")!

    @Test func bulletPointValidation() throws {
        let maxLengthText = String(repeating: "A", count: 66)
        let maxLengthAltText = String(repeating: "A", count: 150)
        let bulletPoint = try BulletPoint(altText: maxLengthAltText, imageIdentifier: imageIdentifier, text: maxLengthText)
        #expect(maxLengthText == bulletPoint.text)
        #expect(maxLengthAltText == bulletPoint.altText)

        #expect(throws: BulletPoint.ValidationError.textTooLong) { try BulletPoint(altText: "Alt text", imageIdentifier: imageIdentifier, text: String(repeating: "A", count: 67)) }
        #expect(throws: BulletPoint.ValidationError.altTextTooLong) { try BulletPoint(altText: String(repeating: "A", count: 151), imageIdentifier: imageIdentifier, text: "Text") }
    }

    @Test func uploadMessageImageValidation() throws {
        let maxLengthAltText = String(repeating: "A", count: 150)
        let image = try UploadMessageImage(imageIdentifier: imageIdentifier, altText: maxLengthAltText)
        #expect(maxLengthAltText == image.altText)

        #expect(throws: UploadMessageImage.ValidationError.altTextTooLong) { try UploadMessageImage(imageIdentifier: imageIdentifier, altText: String(repeating: "A", count: 151)) }
    }

    @Test func uploadMessageRequestBodyValidation() throws {
        let maxLengthHeader = String(repeating: "A", count: 66)
        let maxLengthBody = String(repeating: "A", count: 144)
        let bulletPoint = try BulletPoint(altText: "Alt text", imageIdentifier: imageIdentifier, text: "Text")
        let maxBulletPoints = Array(repeating: bulletPoint, count: 5)
        let requestBody = try UploadMessageRequestBody(header: maxLengthHeader, body: maxLengthBody, bulletPoints: maxBulletPoints)
        #expect(maxLengthHeader == requestBody.header)
        #expect(maxLengthBody == requestBody.body)
        #expect(5 == requestBody.bulletPoints?.count)

        #expect(throws: UploadMessageRequestBody.ValidationError.headerTooLong) { try UploadMessageRequestBody(header: String(repeating: "A", count: 67), body: "Body") }
        #expect(throws: UploadMessageRequestBody.ValidationError.bodyTooLong) { try UploadMessageRequestBody(header: "Header", body: String(repeating: "A", count: 145)) }
        #expect(throws: UploadMessageRequestBody.ValidationError.tooManyBulletPoints) { try UploadMessageRequestBody(header: "Header", body: "Body", bulletPoints: Array(repeating: bulletPoint, count: 6)) }
        #expect(throws: UploadMessageRequestBody.ValidationError.headerTooLong) { try UploadMessageRequestBody(header: String(repeating: "A", count: 67), body: "Body", rawHeaderPosition: "ABOVE_BODY") }
    }

    @Test func realtimeUrlRequestValidation() throws {
        let maxLengthURL = "https://" + String(repeating: "a", count: 248)
        #expect(256 == maxLengthURL.count)
        let request = try RealtimeUrlRequest(realtimeURL: maxLengthURL)
        #expect(maxLengthURL == request.realtimeURL)

        #expect(throws: RealtimeUrlRequest.ValidationError.realtimeURLTooLong) { try RealtimeUrlRequest(realtimeURL: maxLengthURL + "a") }
    }

    @Test func validationMeasuresLengthInUnicodeCodePoints() throws {
        let combiningHeader = String(repeating: "e\u{0301}", count: 33)
        #expect(try combiningHeader == UploadMessageRequestBody(header: combiningHeader, body: "Body").header)
        #expect(throws: UploadMessageRequestBody.ValidationError.headerTooLong) { try UploadMessageRequestBody(header: combiningHeader + "e", body: "Body") }
        #expect(throws: UploadMessageRequestBody.ValidationError.bodyTooLong) { try UploadMessageRequestBody(header: "Header", body: String(repeating: "e\u{0301}", count: 73)) }
        #expect(throws: BulletPoint.ValidationError.textTooLong) { try BulletPoint(altText: "Alt text", imageIdentifier: imageIdentifier, text: combiningHeader + "e") }
        #expect(throws: BulletPoint.ValidationError.altTextTooLong) { try BulletPoint(altText: String(repeating: "e\u{0301}", count: 76), imageIdentifier: imageIdentifier, text: "Text") }
        #expect(throws: UploadMessageImage.ValidationError.altTextTooLong) { try UploadMessageImage(imageIdentifier: imageIdentifier, altText: String(repeating: "e\u{0301}", count: 76)) }
        #expect(throws: RealtimeUrlRequest.ValidationError.realtimeURLTooLong) { try RealtimeUrlRequest(realtimeURL: "https://" + String(repeating: "e\u{0301}", count: 125)) }

        let nonBmpBody = String(repeating: "\u{1F44D}", count: 144)
        #expect(try nonBmpBody == UploadMessageRequestBody(header: "Header", body: nonBmpBody).body)
    }

    @Test func initializersWithDefaultEnumArguments() throws {
        let requestBody = try UploadMessageRequestBody(header: "Header", body: "Body")
        #expect(requestBody.image == nil)
        #expect(requestBody.headerPosition == nil)
        #expect(requestBody.rawHeaderPosition == nil)
        #expect(requestBody.bulletPoints == nil)
        let requestBodyWithImage = try UploadMessageRequestBody(header: "Header", body: "Body", image: nil)
        #expect(requestBodyWithImage.image == nil)
        let requestBodyWithBulletPoints = try UploadMessageRequestBody(header: "Header", body: "Body", bulletPoints: [])
        #expect(0 == requestBodyWithBulletPoints.bulletPoints?.count)
        let requestBodyWithRawHeaderPosition = try UploadMessageRequestBody(header: "Header", body: "Body", rawHeaderPosition: "UNKNOWN")
        #expect(requestBodyWithRawHeaderPosition.headerPosition == nil)
        #expect("UNKNOWN" == requestBodyWithRawHeaderPosition.rawHeaderPosition)

        let alternateProduct = AlternateProduct(messageIdentifier: messageIdentifier, productId: "com.example.product")
        #expect(messageIdentifier == alternateProduct.messageIdentifier)
        #expect("com.example.product" == alternateProduct.productId)
        #expect(alternateProduct.billingPlanType == nil)
        let rawAlternateProduct = AlternateProduct(messageIdentifier: messageIdentifier, productId: "com.example.product", rawBillingPlanType: "UNKNOWN")
        #expect(rawAlternateProduct.billingPlanType == nil)
        #expect("UNKNOWN" == rawAlternateProduct.rawBillingPlanType)

        let emptyImageListItem = GetImageListResponseItem()
        #expect(emptyImageListItem.imageIdentifier == nil)
        let imageListItem = GetImageListResponseItem(imageIdentifier: imageIdentifier)
        #expect(imageIdentifier == imageListItem.imageIdentifier)
        #expect(imageListItem.rawImageState == nil)
        #expect(imageListItem.rawImageSize == nil)
        let typedImageListItem = GetImageListResponseItem(imageIdentifier: imageIdentifier, imageSize: .bulletPoint, imageState: .approved)
        #expect("APPROVED" == typedImageListItem.rawImageState)
        #expect("BULLET_POINT" == typedImageListItem.rawImageSize)
        let rawImageStateItem = GetImageListResponseItem(imageIdentifier: imageIdentifier, rawImageState: "PENDING")
        #expect(ImageState.pending == rawImageStateItem.imageState)
        #expect(rawImageStateItem.rawImageSize == nil)
        let rawImageSizeItem = GetImageListResponseItem(imageIdentifier: imageIdentifier, rawImageSize: "FULL_SIZE")
        #expect(rawImageSizeItem.rawImageState == nil)
        #expect(ImageSize.fullSize == rawImageSizeItem.imageSize)

        let emptyMessageListItem = GetMessageListResponseItem()
        #expect(emptyMessageListItem.messageIdentifier == nil)
        let messageListItem = GetMessageListResponseItem(messageIdentifier: messageIdentifier)
        #expect(messageIdentifier == messageListItem.messageIdentifier)
        #expect(messageListItem.rawMessageState == nil)
        let rawMessageListItem = GetMessageListResponseItem(messageIdentifier: messageIdentifier, rawMessageState: "REJECTED")
        #expect(MessageState.rejected == rawMessageListItem.messageState)
    }

    @Test func alternateProductRequiredFields() throws {
        let alternateProduct = AlternateProduct(messageIdentifier: messageIdentifier, productId: "com.example.product")
        var json = try encodeToDictionary(alternateProduct)
        #expect("a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == json["messageIdentifier"] as? String)
        #expect("com.example.product" == json["productId"] as? String)
        #expect(json["billingPlanType"] == nil)
        json["billingPlanType"] = "MONTHLY"
        TestingUtility.confirmRequiredKeys(AlternateProduct.self, json, requiredKeys: ["messageIdentifier", "productId"])
    }

    @Test func defaultConfigurationRequestRequiredFields() throws {
        let json = try encodeToDictionary(DefaultConfigurationRequest(messageIdentifier: messageIdentifier))
        #expect("a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == json["messageIdentifier"] as? String)
        TestingUtility.confirmRequiredKeys(DefaultConfigurationRequest.self, json, requiredKeys: ["messageIdentifier"])
    }

    @Test func responsesWithoutRequiredFieldsFailToDecode() throws {
        TestingUtility.confirmRequiredKeys(DecodedRealtimeRequestBody.self, TestingUtility.readJsonObject("resources/models/decodedRealtimeRequest.json"), requiredKeys: ["originalTransactionId", "appAppleId", "productId", "userLocale", "requestIdentifier", "signedDate", "environment"])
        let performanceTestResponse = TestingUtility.readJsonObject("resources/models/performanceTestResponse.json")
        TestingUtility.confirmRequiredKeys(PerformanceTestResponse.self, performanceTestResponse, requiredKeys: ["config", "requestId"])
        TestingUtility.confirmRequiredKeys(PerformanceTestConfig.self, performanceTestResponse["config"] as! [String: Any], requiredKeys: ["maxConcurrentRequests", "totalRequests", "totalDuration", "responseTimeThreshold", "successRateThreshold"])
        let performanceTestResultResponse = TestingUtility.readJsonObject("resources/models/performanceTestResultResponse.json")
        TestingUtility.confirmRequiredKeys(PerformanceTestResponseTimes.self, performanceTestResultResponse["responseTimes"] as! [String: Any], requiredKeys: ["average", "p50", "p90", "p95", "p99"])
        TestingUtility.confirmRequiredKeys(RealtimeUrlResponse.self, TestingUtility.readJsonObject("resources/models/getRealtimeUrlResponse.json"), requiredKeys: ["realtimeURL"])
        TestingUtility.confirmRequiredKeys(DefaultConfigurationResponse.self, TestingUtility.readJsonObject("resources/models/getDefaultMessageResponse.json"), requiredKeys: ["messageIdentifier"])
    }

    @Test func performanceTestResultResponseRequiredFields() throws {
        let json = TestingUtility.readJsonObject("resources/models/performanceTestResultResponse.json")
        TestingUtility.confirmRequiredKeys(PerformanceTestResultResponse.self, json, requiredKeys: ["config", "target", "result", "successRate", "numPending", "responseTimes", "failures"])

        var unknownValues = json
        unknownValues["result"] = "UNKNOWN"
        unknownValues["failures"] = ["UNKNOWN": 2, "TIMED_OUT": 1]
        let response = try getJsonDecoder().decode(PerformanceTestResultResponse.self, from: JSONSerialization.data(withJSONObject: unknownValues))
        #expect(response.result == nil)
        #expect("UNKNOWN" == response.rawResult)
        #expect([SendAttemptResult.timedOut: Int32(1)] == response.failures)
        #expect(["UNKNOWN": Int32(2), "TIMED_OUT": Int32(1)] == response.rawFailures)

        var mutableResponse = response
        mutableResponse.result = nil
        mutableResponse.failures = nil
        #expect("UNKNOWN" == mutableResponse.rawResult)
        #expect(["UNKNOWN": Int32(2), "TIMED_OUT": Int32(1)] == mutableResponse.rawFailures)
        mutableResponse.result = .pass
        mutableResponse.failures = [.noResponse: 3]
        #expect("PASS" == mutableResponse.rawResult)
        #expect(["NO_RESPONSE": Int32(3)] == mutableResponse.rawFailures)
    }

    @Test func typedPropertySetters() throws {
        var requestBody = try UploadMessageRequestBody(header: "Header", body: "Body")
        requestBody.headerPosition = .aboveImage
        #expect(HeaderPosition.aboveImage == requestBody.headerPosition)
        #expect("ABOVE_IMAGE" == requestBody.rawHeaderPosition)
        requestBody.headerPosition = nil
        #expect(requestBody.rawHeaderPosition == nil)

        var imageListItem = GetImageListResponseItem(imageIdentifier: imageIdentifier)
        imageListItem.imageState = .rejected
        imageListItem.imageSize = .bulletPoint
        #expect("REJECTED" == imageListItem.rawImageState)
        #expect("BULLET_POINT" == imageListItem.rawImageSize)
        imageListItem.imageState = nil
        imageListItem.imageSize = nil
        #expect(imageListItem.rawImageState == nil)
        #expect(imageListItem.rawImageSize == nil)

        var messageListItem = GetMessageListResponseItem(messageIdentifier: messageIdentifier)
        messageListItem.messageState = .approved
        #expect("APPROVED" == messageListItem.rawMessageState)
        messageListItem.messageState = nil
        #expect(messageListItem.rawMessageState == nil)

        var decodedRealtimeRequestBody = DecodedRealtimeRequestBody(originalTransactionId: "99371282", appAppleId: 531412, productId: "com.example.product", userLocale: "en-US", requestIdentifier: messageIdentifier, environment: .sandbox, signedDate: Date(timeIntervalSince1970: 1698148900))
        decodedRealtimeRequestBody.environment = .production
        #expect(AppStoreEnvironment.production == decodedRealtimeRequestBody.environment)
        #expect("Production" == decodedRealtimeRequestBody.rawEnvironment)
        decodedRealtimeRequestBody.environment = nil
        #expect("Production" == decodedRealtimeRequestBody.rawEnvironment)
    }

    @Test func uuiDsEncodeAsLowercase() throws {
        let lowercaseMessageIdentifier = "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890"
        let lowercaseImageIdentifier = "b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901"

        let message = Message(messageIdentifier: messageIdentifier)
        #expect(try lowercaseMessageIdentifier == encodeToDictionary(message)["messageIdentifier"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(message)
        #expect(try !encodeToDictionary(Message()).keys.contains("messageIdentifier"))

        let alternateProduct = AlternateProduct(messageIdentifier: messageIdentifier, productId: "com.example.product", billingPlanType: .monthly)
        #expect(try lowercaseMessageIdentifier == encodeToDictionary(alternateProduct)["messageIdentifier"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(alternateProduct)

        let promotionalOffer = PromotionalOffer(messageIdentifier: messageIdentifier, promotionalOfferSignatureV2: "signature2")
        let promotionalOfferDictionary = try encodeToDictionary(promotionalOffer)
        #expect(lowercaseMessageIdentifier == promotionalOfferDictionary["messageIdentifier"] as? String)
        #expect("signature2" == promotionalOfferDictionary["promotionalOfferSignatureV2"] as? String)
        #expect(!promotionalOfferDictionary.keys.contains("promotionalOfferSignatureV1"))
        TestingUtility.confirmCodableInternallyConsistent(promotionalOffer)

        let bulletPoint = try BulletPoint(altText: "Alt text", imageIdentifier: imageIdentifier, text: "Text")
        let bulletPointDictionary = try encodeToDictionary(bulletPoint)
        #expect("Text" == bulletPointDictionary["text"] as? String)
        #expect(lowercaseImageIdentifier == bulletPointDictionary["imageIdentifier"] as? String)
        #expect("Alt text" == bulletPointDictionary["altText"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(bulletPoint)

        let image = try UploadMessageImage(imageIdentifier: imageIdentifier, altText: "Alt text")
        let imageDictionary = try encodeToDictionary(image)
        #expect(lowercaseImageIdentifier == imageDictionary["imageIdentifier"] as? String)
        #expect("Alt text" == imageDictionary["altText"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(image)

        let defaultConfigurationRequest = DefaultConfigurationRequest(messageIdentifier: messageIdentifier)
        #expect(try lowercaseMessageIdentifier == encodeToDictionary(defaultConfigurationRequest)["messageIdentifier"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(defaultConfigurationRequest)

        let defaultConfigurationResponse = DefaultConfigurationResponse(messageIdentifier: messageIdentifier)
        #expect(try lowercaseMessageIdentifier == encodeToDictionary(defaultConfigurationResponse)["messageIdentifier"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(defaultConfigurationResponse)

        let imageListItem = GetImageListResponseItem(imageIdentifier: imageIdentifier, imageSize: .fullSize, imageState: .approved)
        #expect(try lowercaseImageIdentifier == encodeToDictionary(imageListItem)["imageIdentifier"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(imageListItem)

        let messageListItem = GetMessageListResponseItem(messageIdentifier: messageIdentifier, messageState: .approved)
        #expect(try lowercaseMessageIdentifier == encodeToDictionary(messageListItem)["messageIdentifier"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(messageListItem)

        let decodedRealtimeRequestBody = DecodedRealtimeRequestBody(originalTransactionId: "99371282", appAppleId: 531412, productId: "com.example.product", userLocale: "en-US", requestIdentifier: messageIdentifier, environment: .sandbox, signedDate: Date(timeIntervalSince1970: 1698148900))
        #expect(try lowercaseMessageIdentifier == encodeToDictionary(decodedRealtimeRequestBody)["requestIdentifier"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(decodedRealtimeRequestBody)

        let performanceTestResponse = PerformanceTestResponse(config: PerformanceTestConfig(maxConcurrentRequests: 10, responseTimeThreshold: 500, successRateThreshold: 95, totalDuration: 60000, totalRequests: 100), requestId: messageIdentifier)
        #expect(try lowercaseMessageIdentifier == encodeToDictionary(performanceTestResponse)["requestId"] as? String)
        TestingUtility.confirmCodableInternallyConsistent(performanceTestResponse)
    }

    @Test func performanceTestResponseRequestIdIsUUID() throws {
        var json = TestingUtility.readJsonObject("resources/models/performanceTestResponse.json")
        json["requestId"] = "C4B87A1D-2E3F-4A5B-9C6D-7E8F9A0B1C2D"
        let response = try getJsonDecoder().decode(PerformanceTestResponse.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(UUID(uuidString: "c4b87a1d-2e3f-4a5b-9c6d-7e8f9a0b1c2d") == response.requestId)
        #expect(try "c4b87a1d-2e3f-4a5b-9c6d-7e8f9a0b1c2d" == encodeToDictionary(response)["requestId"] as? String)

        json["requestId"] = "not-a-uuid"
        #expect(throws: (any Error).self) { try getJsonDecoder().decode(PerformanceTestResponse.self, from: JSONSerialization.data(withJSONObject: json)) }
    }

    private func encodeToDictionary<T: Encodable>(_ value: T) throws -> [String: Any] {
        let data = try getJsonEncoder().encode(value)
        return try JSONSerialization.jsonObject(with: data) as! [String: Any]
    }
}

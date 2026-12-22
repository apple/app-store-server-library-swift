// Copyright (c) 2025 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

struct RealtimeResponseBodyTests {

    private let jsonEncoder = JSONEncoder()
    private let jsonDecoder = JSONDecoder()

    @Test func realtimeResponseBodyWithMessage() throws {
        // Create a RealtimeResponseBody with a Message
        let messageId = UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!
        let message = Message(messageIdentifier: messageId)
        let responseBody = RealtimeResponseBody(message: message)

        // Serialize to JSON
        let jsonData = try jsonEncoder.encode(responseBody)
        let json = try JSONSerialization.jsonObject(with: jsonData) as! [String: Any]

        // Validate JSON structure
        #expect(json.keys.contains("message"), "JSON should have 'message' field")
        let messageDict = json["message"] as! [String: Any]
        #expect(messageDict.keys.contains("messageIdentifier"), "Message should have 'messageIdentifier' field")
        #expect("a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == messageDict["messageIdentifier"] as! String)
        #expect(!json.keys.contains("alternateProduct"), "JSON should not have 'alternateProduct' field")
        #expect(!json.keys.contains("promotionalOffer"), "JSON should not have 'promotionalOffer' field")

        // Deserialize back
        let deserialized = try jsonDecoder.decode(RealtimeResponseBody.self, from: jsonData)

        // Verify
        #expect(deserialized.message != nil)
        #expect(messageId == deserialized.message?.messageIdentifier)
        #expect(deserialized.alternateProduct == nil)
        #expect(deserialized.promotionalOffer == nil)
    }

    @Test func realtimeResponseBodyWithAlternateProduct() throws {
        // Create a RealtimeResponseBody with an AlternateProduct
        let messageId = UUID(uuidString: "b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901")!
        let productId = "com.example.alternate.product"
        let alternateProduct = AlternateProduct(messageIdentifier: messageId, productId: productId, billingPlanType: BillingPlanType.monthly)
        let responseBody = RealtimeResponseBody(alternateProduct: alternateProduct)

        // Serialize to JSON
        let jsonData = try jsonEncoder.encode(responseBody)
        let json = try JSONSerialization.jsonObject(with: jsonData) as! [String: Any]

        // Validate JSON structure
        #expect(json.keys.contains("alternateProduct"), "JSON should have 'alternateProduct' field")
        let alternateProductDict = json["alternateProduct"] as! [String: Any]
        #expect(alternateProductDict.keys.contains("messageIdentifier"), "AlternateProduct should have 'messageIdentifier' field")
        #expect(alternateProductDict.keys.contains("productId"), "AlternateProduct should have 'productId' field")
        #expect("b2c3d4e5-f6a7-8901-b2c3-d4e5f6a78901" == alternateProductDict["messageIdentifier"] as! String)
        #expect("com.example.alternate.product" == alternateProductDict["productId"] as! String)
        #expect("MONTHLY" == alternateProductDict["billingPlanType"] as! String)
        #expect(!json.keys.contains("message"), "JSON should not have 'message' field")
        #expect(!json.keys.contains("promotionalOffer"), "JSON should not have 'promotionalOffer' field")

        // Deserialize back
        let deserialized = try jsonDecoder.decode(RealtimeResponseBody.self, from: jsonData)

        // Verify
        #expect(deserialized.message == nil)
        #expect(deserialized.alternateProduct != nil)
        #expect(messageId == deserialized.alternateProduct?.messageIdentifier)
        #expect(productId == deserialized.alternateProduct?.productId)
        #expect(BillingPlanType.monthly == deserialized.alternateProduct?.billingPlanType)
        #expect("MONTHLY" == deserialized.alternateProduct?.rawBillingPlanType)
        #expect(deserialized.promotionalOffer == nil)
    }

    @Test func realtimeResponseBodyWithPromotionalOfferV2() throws {
        // Create a RealtimeResponseBody with a PromotionalOffer (V2 signature)
        let messageId = UUID(uuidString: "c3d4e5f6-a789-0123-c3d4-e5f6a7890123")!
        let signatureV2 = "signature2"
        let promotionalOffer = PromotionalOffer(messageIdentifier: messageId, promotionalOfferSignatureV2: signatureV2)
        let responseBody = RealtimeResponseBody(promotionalOffer: promotionalOffer)

        // Serialize to JSON
        let jsonData = try jsonEncoder.encode(responseBody)
        let json = try JSONSerialization.jsonObject(with: jsonData) as! [String: Any]

        // Validate JSON structure
        #expect(json.keys.contains("promotionalOffer"), "JSON should have 'promotionalOffer' field")
        let promotionalOfferDict = json["promotionalOffer"] as! [String: Any]
        #expect(promotionalOfferDict.keys.contains("messageIdentifier"), "PromotionalOffer should have 'messageIdentifier' field")
        #expect(promotionalOfferDict.keys.contains("promotionalOfferSignatureV2"), "PromotionalOffer should have 'promotionalOfferSignatureV2' field")
        #expect("c3d4e5f6-a789-0123-c3d4-e5f6a7890123" == promotionalOfferDict["messageIdentifier"] as! String)
        #expect("signature2" == promotionalOfferDict["promotionalOfferSignatureV2"] as! String)
        #expect(!promotionalOfferDict.keys.contains("promotionalOfferSignatureV1"), "PromotionalOffer should not have 'promotionalOfferSignatureV1' field")
        #expect(!json.keys.contains("message"), "JSON should not have 'message' field")
        #expect(!json.keys.contains("alternateProduct"), "JSON should not have 'alternateProduct' field")

        // Deserialize back
        let deserialized = try jsonDecoder.decode(RealtimeResponseBody.self, from: jsonData)

        // Verify
        #expect(deserialized.message == nil)
        #expect(deserialized.alternateProduct == nil)
        #expect(deserialized.promotionalOffer != nil)
        #expect(messageId == deserialized.promotionalOffer?.messageIdentifier)
        #expect(signatureV2 == deserialized.promotionalOffer?.promotionalOfferSignatureV2)
        #expect(deserialized.promotionalOffer?.promotionalOfferSignatureV1 == nil)
    }

    @Test func realtimeResponseBodyWithPromotionalOfferV1() throws {
        // Create a RealtimeResponseBody with a PromotionalOffer (V1 signature)
        let messageId = UUID(uuidString: "d4e5f6a7-8901-2345-d4e5-f6a789012345")!
        let nonce = UUID(uuidString: "e5f6a789-0123-4567-e5f6-a78901234567")!
        let appAccountToken = UUID(uuidString: "f6a78901-2345-6789-f6a7-890123456789")!
        let signatureV1 = PromotionalOfferSignatureV1(
            encodedSignature: "base64encodedSignature",
            productId: "com.example.product",
            nonce: nonce,
            timestamp: Date(timeIntervalSince1970: 1698148900),
            keyId: "keyId123",
            offerIdentifier: "offer123",
            appAccountToken: appAccountToken
        )

        let promotionalOffer = PromotionalOffer(messageIdentifier: messageId, promotionalOfferSignatureV1: signatureV1)
        let responseBody = RealtimeResponseBody(promotionalOffer: promotionalOffer)

        let jsonData = try getJsonEncoder().encode(responseBody)
        let json = try JSONSerialization.jsonObject(with: jsonData) as! [String: Any]

        // Validate JSON structure
        #expect(json.keys.contains("promotionalOffer"), "JSON should have 'promotionalOffer' field")
        let promotionalOfferDict = json["promotionalOffer"] as! [String: Any]
        #expect(promotionalOfferDict.keys.contains("messageIdentifier"), "PromotionalOffer should have 'messageIdentifier' field")
        #expect(promotionalOfferDict.keys.contains("promotionalOfferSignatureV1"), "PromotionalOffer should have 'promotionalOfferSignatureV1' field")
        #expect("d4e5f6a7-8901-2345-d4e5-f6a789012345" == promotionalOfferDict["messageIdentifier"] as! String)

        let v1Dict = promotionalOfferDict["promotionalOfferSignatureV1"] as! [String: Any]
        #expect(v1Dict.keys.contains("encodedSignature"), "V1 signature should have 'encodedSignature' field")
        #expect(v1Dict.keys.contains("productId"), "V1 signature should have 'productId' field")
        #expect(v1Dict.keys.contains("nonce"), "V1 signature should have 'nonce' field")
        #expect(v1Dict.keys.contains("timestamp"), "V1 signature should have 'timestamp' field")
        #expect(v1Dict.keys.contains("keyId"), "V1 signature should have 'keyId' field")
        #expect(v1Dict.keys.contains("offerIdentifier"), "V1 signature should have 'offerIdentifier' field")
        #expect(v1Dict.keys.contains("appAccountToken"), "V1 signature should have 'appAccountToken' field")
        #expect("base64encodedSignature" == v1Dict["encodedSignature"] as! String)
        #expect("com.example.product" == v1Dict["productId"] as! String)
        #expect("e5f6a789-0123-4567-e5f6-a78901234567" == v1Dict["nonce"] as! String)
        #expect(1698148900000 == v1Dict["timestamp"] as! Int64)
        #expect("keyId123" == v1Dict["keyId"] as! String)
        #expect("offer123" == v1Dict["offerIdentifier"] as! String)
        #expect("f6a78901-2345-6789-f6a7-890123456789" == v1Dict["appAccountToken"] as! String)

        #expect(!promotionalOfferDict.keys.contains("promotionalOfferSignatureV2"), "PromotionalOffer should not have 'promotionalOfferSignatureV2' field")
        #expect(!json.keys.contains("message"), "JSON should not have 'message' field")
        #expect(!json.keys.contains("alternateProduct"), "JSON should not have 'alternateProduct' field")

        let deserialized = try getJsonDecoder().decode(RealtimeResponseBody.self, from: jsonData)

        // Verify
        #expect(deserialized.message == nil)
        #expect(deserialized.alternateProduct == nil)
        #expect(deserialized.promotionalOffer != nil)
        #expect(messageId == deserialized.promotionalOffer?.messageIdentifier)
        #expect(deserialized.promotionalOffer?.promotionalOfferSignatureV2 == nil)
        #expect(deserialized.promotionalOffer?.promotionalOfferSignatureV1 != nil)

        let deserializedV1 = deserialized.promotionalOffer!.promotionalOfferSignatureV1!
        #expect("com.example.product" == deserializedV1.productId)
        #expect("offer123" == deserializedV1.offerIdentifier)
        #expect(nonce == deserializedV1.nonce)
        #expect(Date(timeIntervalSince1970: 1698148900) == deserializedV1.timestamp)
        #expect("keyId123" == deserializedV1.keyId)
        #expect(appAccountToken == deserializedV1.appAccountToken)
        #expect("base64encodedSignature" == deserializedV1.encodedSignature)
    }

    @Test func promotionalOfferSignatureV1TimestampEncodesIntegerMilliseconds() throws {
        let signatureV1 = PromotionalOfferSignatureV1(
            encodedSignature: "base64encodedSignature",
            productId: "com.example.product",
            nonce: UUID(uuidString: "E5F6A789-0123-4567-E5F6-A78901234567")!,
            timestamp: Date(timeIntervalSince1970: 1698148900.123),
            keyId: "keyId123",
            offerIdentifier: "offer123"
        )
        let responseBody = RealtimeResponseBody(promotionalOffer: PromotionalOffer(messageIdentifier: UUID(uuidString: "d4e5f6a7-8901-2345-d4e5-f6a789012345")!, promotionalOfferSignatureV1: signatureV1))

        let jsonData = try getJsonEncoder().encode(responseBody)
        let jsonString = String(data: jsonData, encoding: .utf8)!
        #expect(jsonString.contains("\"timestamp\":1698148900123"), "\(jsonString)")
        let v1Dict = ((try JSONSerialization.jsonObject(with: jsonData) as! [String: Any])["promotionalOffer"] as! [String: Any])["promotionalOfferSignatureV1"] as! [String: Any]
        #expect(1698148900123 == v1Dict["timestamp"] as! Int64)
        #expect("e5f6a789-0123-4567-e5f6-a78901234567" == v1Dict["nonce"] as! String)

        let decoded = try getJsonDecoder().decode(RealtimeResponseBody.self, from: jsonData)
        let decodedV1 = decoded.promotionalOffer!.promotionalOfferSignatureV1!
        #expect(1698148900123 == Int64((decodedV1.timestamp.timeIntervalSince1970 * 1000.0).rounded(.towardZero)))
    }

    @Test func realtimeResponseBodyWithPlainJSONEncoderAndDecoder() throws {
        let signatureV1 = PromotionalOfferSignatureV1(
            encodedSignature: "base64encodedSignature",
            productId: "com.example.product",
            nonce: UUID(uuidString: "e5f6a789-0123-4567-e5f6-a78901234567")!,
            timestamp: Date(timeIntervalSince1970: 1698148900.1239),
            keyId: "keyId123",
            offerIdentifier: "offer123"
        )
        let responseBody = RealtimeResponseBody(promotionalOffer: PromotionalOffer(messageIdentifier: UUID(uuidString: "d4e5f6a7-8901-2345-d4e5-f6a789012345")!, promotionalOfferSignatureV1: signatureV1))

        let plainData = try JSONEncoder().encode(responseBody)
        let plainString = String(data: plainData, encoding: .utf8)!
        #expect(plainString.contains("\"timestamp\":1698148900123,") || plainString.contains("\"timestamp\":1698148900123}"), "\(plainString)")
        let plainJson = try JSONSerialization.jsonObject(with: plainData) as! NSDictionary
        let v1Dict = (plainJson["promotionalOffer"] as! [String: Any])["promotionalOfferSignatureV1"] as! [String: Any]
        #expect(1698148900123 == v1Dict["timestamp"] as! Int64)
        #expect(try JSONSerialization.jsonObject(with: getJsonEncoder().encode(responseBody)) as! NSDictionary == plainJson)

        let strategies: [JSONEncoder.DateEncodingStrategy] = [.deferredToDate, .secondsSince1970, .millisecondsSince1970, .iso8601]
        for strategy in strategies {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = strategy
            #expect(try plainJson == JSONSerialization.jsonObject(with: encoder.encode(responseBody)) as! NSDictionary)
        }

        let decoded = try JSONDecoder().decode(RealtimeResponseBody.self, from: plainData)
        let decodedV1 = decoded.promotionalOffer!.promotionalOfferSignatureV1!
        #expect(Date(timeIntervalSince1970: 1698148900.123) == decodedV1.timestamp)
        #expect(try getJsonDecoder().decode(RealtimeResponseBody.self, from: plainData) == decoded)
        let isoDecoder = JSONDecoder()
        isoDecoder.dateDecodingStrategy = .iso8601
        #expect(try decoded == isoDecoder.decode(RealtimeResponseBody.self, from: plainData))
    }

    @Test func promotionalOfferSignatureV1DecodesFractionalMilliseconds() throws {
        let json = "{\"encodedSignature\":\"sig\",\"productId\":\"p\",\"nonce\":\"e5f6a789-0123-4567-e5f6-a78901234567\",\"timestamp\":1698148900123.75,\"keyId\":\"k\",\"offerIdentifier\":\"o\"}"
        let data = json.data(using: .utf8)!
        let library = try getJsonDecoder().decode(PromotionalOfferSignatureV1.self, from: data)
        let plain = try JSONDecoder().decode(PromotionalOfferSignatureV1.self, from: data)
        #expect(Date(timeIntervalSince1970: 1698148900123.75 / 1000.0) == library.timestamp)
        #expect(library == plain)
        let v1Dict = try JSONSerialization.jsonObject(with: JSONEncoder().encode(plain)) as! [String: Any]
        #expect(1698148900123 == v1Dict["timestamp"] as! Int64)
    }

    @Test func promotionalOfferSignatureV1RejectsInvalidUUID() throws {
        let json = "{\"encodedSignature\":\"sig\",\"productId\":\"p\",\"nonce\":\"not-a-uuid\",\"timestamp\":1698148900123,\"keyId\":\"k\",\"offerIdentifier\":\"o\"}"
        guard let error = #expect(throws: DecodingError.self, performing: { try getJsonDecoder().decode(PromotionalOfferSignatureV1.self, from: json.data(using: .utf8)!) }) else {
            return
        }
        guard case .dataCorrupted(let context) = error else {
            Issue.record("Expected DecodingError.dataCorrupted, got \(error)")
            return
        }
        #expect("nonce" == context.codingPath.last?.stringValue)
    }

    @Test func realtimeResponseBodyWithAdvancedCommerceInfo() throws {
        let messageId = UUID(uuidString: "a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890")!
        let acData = "eyJhbGciOiJFUzI1NiJ9.base64data"
        let acInfo = AdvancedCommerceInfo(messageIdentifier: messageId, advancedCommerceData: acData)
        let responseBody = RealtimeResponseBody(advancedCommerceInfo: acInfo)

        let jsonData = try jsonEncoder.encode(responseBody)
        let json = try JSONSerialization.jsonObject(with: jsonData) as! [String: Any]

        #expect(json.keys.contains("advancedCommerceInfo"))
        let acInfoDict = json["advancedCommerceInfo"] as! [String: Any]
        #expect("a1b2c3d4-e5f6-7890-a1b2-c3d4e5f67890" == acInfoDict["messageIdentifier"] as! String)
        #expect(acData == acInfoDict["advancedCommerceData"] as! String)
        #expect(!json.keys.contains("message"))
        #expect(!json.keys.contains("alternateProduct"))
        #expect(!json.keys.contains("promotionalOffer"))

        let deserialized = try jsonDecoder.decode(RealtimeResponseBody.self, from: jsonData)

        #expect(deserialized.message == nil)
        #expect(deserialized.alternateProduct == nil)
        #expect(deserialized.promotionalOffer == nil)
        #expect(deserialized.advancedCommerceInfo != nil)
        #expect(messageId == deserialized.advancedCommerceInfo?.messageIdentifier)
        #expect(acData == deserialized.advancedCommerceInfo?.advancedCommerceData)
    }

    @Test func realtimeResponseBodySerialization() throws {
        // Test that JSON serialization uses correct field names
        let messageId = UUID(uuidString: "12345678-1234-1234-1234-123456789012")!
        let message = Message(messageIdentifier: messageId)
        let responseBody = RealtimeResponseBody(message: message)

        let jsonData = try jsonEncoder.encode(responseBody)
        let jsonString = String(data: jsonData, encoding: .utf8)!

        // Verify JSON contains correct field names
        #expect(jsonString.contains("\"message\""))
        #expect(jsonString.contains("\"messageIdentifier\""))
        #expect(jsonString.contains("\"12345678-1234-1234-1234-123456789012\""))
    }
}

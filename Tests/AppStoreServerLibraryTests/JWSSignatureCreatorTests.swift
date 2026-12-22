// Copyright (c) 2025 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

import X509

struct JWSSignatureCreatorTests {

    @Test func promotionalOfferV2SignatureCreator() async throws {
        let key = TestingUtility.readFile("resources/certs/testSigningKey.p8")
        
        let signatureCreator = try PromotionalOfferV2SignatureCreator(signingKey: key, keyId: "keyId", issuerId: "issuerId", bundleId: "bundleId")
        let signature = try await signatureCreator.createSignature(productId: "productId", offerIdentifier: "offerIdentifier", transactionId: "transactionId")
        let tokenComponents = signature.components(separatedBy: ".")
        guard let headerData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[0])),
              let payloadData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[1])) else {
            Issue.record()
            return
        }
        let header = try JSONSerialization.jsonObject(with: headerData) as! [String: Any]
        let payload = try JSONSerialization.jsonObject(with: payloadData) as! [String: Any]
        
        // Header
        #expect("JWT" == header["typ"] as! String)
        #expect("ES256" == header["alg"] as! String)
        #expect("keyId" == header["kid"] as! String)
        // Payload
        #expect("issuerId" == payload["iss"] as! String)
        assertIssuedAtIsIntegerSeconds(payloadData)
        #expect(payload["exp"] == nil)
        #expect("promotional-offer" == payload["aud"] as! String)
        #expect("bundleId" == payload["bid"] as! String)
        assertNonceIsLowercaseUUID(payload["nonce"])
        #expect("productId" == payload["productId"] as! String)
        #expect("offerIdentifier" == payload["offerIdentifier"] as! String)
        #expect("transactionId" == payload["transactionId"] as! String)
    }
    
    @Test func promotionalOfferV2SignatureCreatorWithoutTransactionId() async throws {
        let key = TestingUtility.readFile("resources/certs/testSigningKey.p8")
        
        let signatureCreator = try PromotionalOfferV2SignatureCreator(signingKey: key, keyId: "keyId", issuerId: "issuerId", bundleId: "bundleId")
        let signature = try await signatureCreator.createSignature(productId: "productId", offerIdentifier: "offerIdentifier", transactionId: nil)
        let tokenComponents = signature.components(separatedBy: ".")
        guard let payloadData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[1])) else {
            Issue.record()
            return
        }
        let payload = try JSONSerialization.jsonObject(with: payloadData) as! [String: Any]
        #expect(payload["transactionId"] == nil)
    }
    
    @Test func introductoryOfferEligibilitySignatureCreator() async throws {
        let key = TestingUtility.readFile("resources/certs/testSigningKey.p8")
        
        let signatureCreator = try IntroductoryOfferEligibilitySignatureCreator(signingKey: key, keyId: "keyId", issuerId: "issuerId", bundleId: "bundleId")
        let signature = try await signatureCreator.createSignature(productId: "productId", allowIntroductoryOffer: true, transactionId: "transactionId")
        let tokenComponents = signature.components(separatedBy: ".")
        guard let headerData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[0])),
              let payloadData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[1])) else {
            Issue.record()
            return
        }
        let header = try JSONSerialization.jsonObject(with: headerData) as! [String: Any]
        let payload = try JSONSerialization.jsonObject(with: payloadData) as! [String: Any]
        
        // Header
        #expect("JWT" == header["typ"] as! String)
        #expect("ES256" == header["alg"] as! String)
        #expect("keyId" == header["kid"] as! String)
        // Payload
        #expect("issuerId" == payload["iss"] as! String)
        assertIssuedAtIsIntegerSeconds(payloadData)
        #expect(payload["exp"] == nil)
        #expect("introductory-offer-eligibility" == payload["aud"] as! String)
        #expect("bundleId" == payload["bid"] as! String)
        assertNonceIsLowercaseUUID(payload["nonce"])
        #expect("productId" == payload["productId"] as! String)
        #expect(true == payload["allowIntroductoryOffer"] as! Bool)
        #expect("transactionId" == payload["transactionId"] as! String)
    }
    
    @Test func advancedCommerceInAppSignatureCreator() async throws {
        let key = TestingUtility.readFile("resources/certs/testSigningKey.p8")
        
        let signatureCreator = try AdvancedCommerceInAppSignatureCreator(signingKey: key, keyId: "keyId", issuerId: "issuerId", bundleId: "bundleId")
        let inAppRequest = TestInAppRequest(testData: "testData")
        let signature = try await signatureCreator.createSignature(advancedCommerceInAppRequest: inAppRequest)
        let tokenComponents = signature.components(separatedBy: ".")
        guard let headerData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[0])),
              let payloadData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[1])) else {
            Issue.record()
            return
        }
        let header = try JSONSerialization.jsonObject(with: headerData) as! [String: Any]
        let payload = try JSONSerialization.jsonObject(with: payloadData) as! [String: Any]
        
        // Header
        #expect("JWT" == header["typ"] as! String)
        #expect("ES256" == header["alg"] as! String)
        #expect("keyId" == header["kid"] as! String)
        // Payload
        #expect("issuerId" == payload["iss"] as! String)
        assertIssuedAtIsIntegerSeconds(payloadData)
        #expect(payload["exp"] == nil)
        #expect("advanced-commerce-api" == payload["aud"] as! String)
        #expect("bundleId" == payload["bid"] as! String)
        assertNonceIsLowercaseUUID(payload["nonce"])
        let base64EncodedRequest = payload["request"] as! String
        guard let requestData = Foundation.Data(base64Encoded: base64EncodedRequest) else {
            Issue.record()
            return
        }
        let decodedRequest = try JSONSerialization.jsonObject(with: requestData) as! [String: Any]
        #expect("testData" == decodedRequest["testData"] as! String)
    }
    
    @Test func advancedCommerceInAppSignatureCreatorWithAdvancedCommerceRequest() async throws {
        let key = TestingUtility.readFile("resources/certs/testSigningKey.p8")
        
        let signatureCreator = try AdvancedCommerceInAppSignatureCreator(signingKey: key, keyId: "keyId", issuerId: "issuerId", bundleId: "bundleId")
        let requestInfo = AdvancedCommerceRequestInfo(requestReferenceId: UUID(uuidString: "f55df048-4cd8-4261-b404-b6f813ff70e5")!, appAccountToken: UUID(uuidString: "7e3fb20b-4cdb-47cc-936d-99d65f608138")!, consistencyToken: "consistencyToken")
        let inAppRequest = try AdvancedCommerceSubscriptionReactivateInAppRequestV1(requestInfo: requestInfo, transactionId: "transactionId", items: [AdvancedCommerceSubscriptionReactivateItem(sku: "sku")], storefront: "USA")
        let signature = try await signatureCreator.createSignature(advancedCommerceInAppRequest: inAppRequest)
        let tokenComponents = signature.components(separatedBy: ".")
        guard let payloadData = Foundation.Data(base64Encoded: base64URLToBase64(tokenComponents[1])) else {
            Issue.record()
            return
        }
        let payload = try JSONSerialization.jsonObject(with: payloadData) as! [String: Any]
        #expect("advanced-commerce-api" == payload["aud"] as! String)
        guard let requestData = Foundation.Data(base64Encoded: payload["request"] as! String) else {
            Issue.record()
            return
        }
        let decodedRequest = try JSONSerialization.jsonObject(with: requestData) as! [String: Any]
        #expect("REACTIVATE_SUBSCRIPTION" == decodedRequest["operation"] as! String)
        #expect("1" == decodedRequest["version"] as! String)
        #expect("transactionId" == decodedRequest["transactionId"] as! String)
        #expect("USA" == decodedRequest["storefront"] as! String)
        let decodedRequestInfo = decodedRequest["requestInfo"] as! [String: Any]
        #expect("f55df048-4cd8-4261-b404-b6f813ff70e5" == decodedRequestInfo["requestReferenceId"] as! String)
        #expect("7e3fb20b-4cdb-47cc-936d-99d65f608138" == decodedRequestInfo["appAccountToken"] as! String)
        #expect("consistencyToken" == decodedRequestInfo["consistencyToken"] as! String)
        let decodedItems = decodedRequest["items"] as! [[String: Any]]
        #expect(1 == decodedItems.count)
        #expect("sku" == decodedItems[0]["SKU"] as! String)
        #expect(try inAppRequest == getJsonDecoder().decode(AdvancedCommerceSubscriptionReactivateInAppRequestV1.self, from: requestData))
    }
    
    private func assertIssuedAtIsIntegerSeconds(_ payloadData: Foundation.Data, sourceLocation: SourceLocation = #_sourceLocation) {
        let payloadString = String(decoding: payloadData, as: UTF8.self)
        guard let range = payloadString.range(of: #""iat":[0-9]+[,}]"#, options: .regularExpression) else {
            Issue.record(sourceLocation: sourceLocation)
            return
        }
        let iat = Int64(payloadString[range].dropFirst(6).dropLast())!
        #expect(abs(iat - Int64(Date().timeIntervalSince1970)) <= 60, sourceLocation: sourceLocation)
    }
    
    private func assertNonceIsLowercaseUUID(_ nonce: Any?, sourceLocation: SourceLocation = #_sourceLocation) {
        guard let nonce = nonce as? String else {
            Issue.record(sourceLocation: sourceLocation)
            return
        }
        #expect(UUID(uuidString: nonce) != nil, sourceLocation: sourceLocation)
        #expect(nonce.lowercased() == nonce, sourceLocation: sourceLocation)
    }
    
    struct TestInAppRequest: AdvancedCommerceInAppRequest {
        var testData: String
        
        init(testData: String) {
            self.testData = testData
        }
    }
}

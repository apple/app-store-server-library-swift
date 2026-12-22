// Copyright (c) 2023 Apple Inc. Licensed under MIT License.

import Foundation
@testable import AppStoreServerLibrary

import JWTKit
import Crypto
import Testing

public class TestingUtility {

    public static func readFile(_ path: String) -> String {
        let absolutePath = Bundle.module.url(forResource: path, withExtension: "")!
        return try! String(contentsOf: absolutePath, encoding: .utf8)
    }
    
    public static func readBytes(_ path: String) -> Data {
        let absolutePath = Bundle.module.url(forResource: path, withExtension: "")!
        return try! Data(contentsOf: absolutePath)
    }

    public static func readJsonObject(_ path: String) -> [String: Any] {
        return try! JSONSerialization.jsonObject(with: readBytes(path)) as! [String: Any]
    }

    public static func getSignedDataVerifier(_ environment: AppStoreEnvironment, _ bundleId: String, _ appAppleId: Int64) -> SignedDataVerifier {
        return try! SignedDataVerifier(rootCertificates: [readBytes("resources/certs/testCA.der")], bundleId: bundleId, appAppleId: appAppleId, environment: environment, enableOnlineChecks: false)
    }
    
    public static func getSignedDataVerifier(_ environment: AppStoreEnvironment, _ bundleId: String) -> SignedDataVerifier {
        return getSignedDataVerifier(environment, bundleId, 1234)
    }
    
    public static func getSignedDataVerifier() -> SignedDataVerifier {
        return getSignedDataVerifier(.localTesting, "com.example")
}
    
    public static func confirmCodableInternallyConsistent<T>(_ codable: T) where T : Codable, T : Equatable {
        let type = type(of: codable)
        let parsedValue = try! getJsonDecoder().decode(type, from: getJsonEncoder().encode(codable))
        #expect(parsedValue == codable)
    }
    
    public static func confirmRequiredKeys<T>(_ type: T.Type, _ json: [String: Any], requiredKeys: [String], sourceLocation: SourceLocation = #_sourceLocation) where T : Decodable {
        #expect(throws: Never.self, sourceLocation: sourceLocation) { try getJsonDecoder().decode(type, from: JSONSerialization.data(withJSONObject: json)) }
        let requiredOnly = json.filter { requiredKeys.contains($0.key) }
        #expect(requiredKeys.count == requiredOnly.count, sourceLocation: sourceLocation)
        #expect(throws: Never.self, sourceLocation: sourceLocation) { try getJsonDecoder().decode(type, from: JSONSerialization.data(withJSONObject: requiredOnly)) }
        for key in requiredKeys {
            var missingKey = json
            missingKey.removeValue(forKey: key)
            guard let error = #expect(throws: DecodingError.self, sourceLocation: sourceLocation, performing: { try getJsonDecoder().decode(type, from: JSONSerialization.data(withJSONObject: missingKey)) }) else {
                continue
            }
            guard case .keyNotFound(let codingKey, _) = error else {
                Issue.record("Expected DecodingError.keyNotFound for \(key), got \(error)", sourceLocation: sourceLocation)
                continue
            }
            #expect(key == codingKey.stringValue, sourceLocation: sourceLocation)
        }
    }

    public static func createSignedDataFromJson(_ path: String) -> String {
        return createSignedDataFromJsonString(readFile(path))
    }

    public static func createSignedDataFromJsonString(_ payload: String) -> String {
        let signingKey = Crypto.P256.Signing.PrivateKey()

        let header = JWTHeader(alg: "ES256")

        let encoder = JSONEncoder()
        let headerData = try! encoder.encode(header)
        let encodedHeader = headerData.base64EncodedString()
        let encodedPayload = base64ToBase64URL(payload.data(using: .utf8)!.base64EncodedString())

        var signingInput = "\(encodedHeader).\(encodedPayload)"
        let signature = try! signingInput.withUTF8 { try signingKey.signature(for: $0) }
        return "\(signingInput).\(base64ToBase64URL(signature.rawRepresentation.base64EncodedString()))"
    }
    
    private static func base64ToBase64URL(_ encodedString: String) -> String {
        return encodedString
            .replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
    }
}

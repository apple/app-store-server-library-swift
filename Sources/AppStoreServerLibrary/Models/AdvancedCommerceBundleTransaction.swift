// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[BundleTransaction](https://developer.apple.com/documentation/advancedcommerceapi/bundletransaction)
public struct AdvancedCommerceBundleTransaction: Decodable, Encodable, Hashable, Sendable {

    public init(signedRenewalInfo: String, signedTransactionInfo: String) {
        self.signedRenewalInfo = signedRenewalInfo
        self.signedTransactionInfo = signedTransactionInfo
    }

    ///Subscription renewal information signed by the App Store, in JSON Web Signature (JWS) format.
    ///
    ///[JWSRenewalInfo](https://developer.apple.com/documentation/advancedcommerceapi/jwsrenewalinfo)
    public var signedRenewalInfo: String

    ///Transaction information signed by the App Store, in JSON Web Signature (JWS) Compact Serialization format.
    ///
    ///[JWSTransaction](https://developer.apple.com/documentation/advancedcommerceapi/jwstransaction)
    public var signedTransactionInfo: String
}

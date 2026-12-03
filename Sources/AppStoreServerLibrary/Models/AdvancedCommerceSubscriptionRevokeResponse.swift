// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The response body for a successful revoke-subscription request.
///
///[SubscriptionRevokeResponse](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionrevokeresponse)
public struct AdvancedCommerceSubscriptionRevokeResponse: Decodable, Encodable, Hashable, Sendable {

    public init(signedRenewalInfo: String, signedTransactionInfo: String, transactions: [AdvancedCommerceBundleTransaction]? = nil) {
        self.signedRenewalInfo = signedRenewalInfo
        self.signedTransactionInfo = signedTransactionInfo
        self.transactions = transactions
    }

    ///Subscription renewal information signed by the App Store, in JSON Web Signature (JWS) format.
    ///
    ///[JWSRenewalInfo](https://developer.apple.com/documentation/advancedcommerceapi/jwsrenewalinfo)
    public var signedRenewalInfo: String

    ///Transaction information signed by the App Store, in JWS Compact Serialization format.
    ///
    ///[JWSTransaction](https://developer.apple.com/documentation/advancedcommerceapi/jwstransaction)
    public var signedTransactionInfo: String

    ///[BundleTransaction](https://developer.apple.com/documentation/advancedcommerceapi/bundletransaction)
    public var transactions: [AdvancedCommerceBundleTransaction]?
}

// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[TransactionsResponse](https://developer.apple.com/documentation/advancedcommerceapi/transactionsresponse)
public struct AdvancedCommerceTransactionsResponse: Decodable, Encodable, Hashable, Sendable {

    public init(transactions: [AdvancedCommerceTransaction], signedRenewalInfo: String? = nil, signedTransactionInfo: String? = nil) {
        self.transactions = transactions
        self.signedRenewalInfo = signedRenewalInfo
        self.signedTransactionInfo = signedTransactionInfo
    }

    ///Subscription renewal information signed by the App Store, in JSON Web Signature (JWS) format.
    ///
    ///[JWSRenewalInfo](https://developer.apple.com/documentation/advancedcommerceapi/jwsrenewalinfo)
    public var signedRenewalInfo: String?

    ///Transaction information signed by the App Store, in JSON Web Signature (JWS) Compact Serialization format.
    ///
    ///[JWSTransaction](https://developer.apple.com/documentation/advancedcommerceapi/jwstransaction)
    public var signedTransactionInfo: String?

    ///[Transaction](https://developer.apple.com/documentation/advancedcommerceapi/transaction)
    public var transactions: [AdvancedCommerceTransaction]
}

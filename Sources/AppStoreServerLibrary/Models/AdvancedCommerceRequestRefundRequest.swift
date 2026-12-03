// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The request body for requesting a refund for a transaction.
///
///[RequestRefundRequest](https://developer.apple.com/documentation/advancedcommerceapi/requestrefundrequest)
public struct AdvancedCommerceRequestRefundRequest: Decodable, Encodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, refundItem: AdvancedCommerceRefundItem, currency: String? = nil, refundRiskingPreference: Bool? = nil, storefront: String? = nil) {
        self.requestInfo = requestInfo
        self.refundItem = refundItem
        self.currency = currency
        self.refundRiskingPreference = refundRiskingPreference
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///The currency of the transaction.
    ///
    ///[currency](https://developer.apple.com/documentation/advancedcommerceapi/currency)
    public var currency: String?

    ///Information about the item to refund, such as its SKU, the type of refund, and whether to revoke entitlement.
    ///
    ///[RefundItem](https://developer.apple.com/documentation/advancedcommerceapi/refunditem)
    public var refundItem: AdvancedCommerceRefundItem

    ///A Boolean value that indicates whether the App Store asks you for consumption data to help inform the refund decision.
    ///
    ///[refundRiskingPreference](https://developer.apple.com/documentation/advancedcommerceapi/refundriskingpreference)
    public var refundRiskingPreference: Bool?

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?
}

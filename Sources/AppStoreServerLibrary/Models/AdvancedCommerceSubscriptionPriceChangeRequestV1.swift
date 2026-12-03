// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[SubscriptionPriceChangeRequestV1](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionpricechangerequestv1)
public struct AdvancedCommerceSubscriptionPriceChangeRequestV1: Decodable, Encodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, items: [AdvancedCommerceSubscriptionPriceChangeItemV1], currency: String? = nil, storefront: String? = nil) throws {
        self.requestInfo = requestInfo
        self.items = try HelperValidationUtils.validateItems(items)
        self.currency = currency
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///The three-letter ISO 4217 currency code for the price of a product.
    ///
    ///[currency](https://developer.apple.com/documentation/advancedcommerceapi/currency)
    public var currency: String?

    ///[SubscriptionPriceChangeItemV1](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionpricechangeitemv1)
    public var items: [AdvancedCommerceSubscriptionPriceChangeItemV1]

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    public enum CodingKeys: CodingKey {
        case requestInfo
        case currency
        case items
        case storefront
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encode(HelperValidationUtils.validateItems(self.items), forKey: .items)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
    }
}

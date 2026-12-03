// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[OneTimeChargeCreateRequestV1](https://developer.apple.com/documentation/advancedcommerceapi/onetimechargecreaterequestv1)
public struct AdvancedCommerceOneTimeChargeCreateRequestV1: AdvancedCommerceInAppRequest, Decodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, currency: String, item: AdvancedCommerceOneTimeChargeItemV1, taxCode: String, storefront: String? = nil) {
        self.requestInfo = requestInfo
        self.currency = currency
        self.item = item
        self.taxCode = taxCode
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///[OneTimeChargeCreateRequestV1](https://developer.apple.com/documentation/advancedcommerceapi/onetimechargecreaterequestv1)
    private var operation: String {
        return "CREATE_ONE_TIME_CHARGE"
    }

    ///A number that represents the version of the data structure or Advanced Commerce API.
    ///
    ///[versionV1](https://developer.apple.com/documentation/advancedcommerceapi/versionv1)
    private var version: String {
        return "1"
    }

    ///The three-letter ISO 4217 currency code for the price of a product.
    ///
    ///[currency](https://developer.apple.com/documentation/advancedcommerceapi/currency)
    public var currency: String

    ///[OneTimeChargeItemV1](https://developer.apple.com/documentation/advancedcommerceapi/onetimechargeitemv1)
    public var item: AdvancedCommerceOneTimeChargeItemV1

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    ///A tax code that applies to a SKU.
    ///
    ///[taxCode](https://developer.apple.com/documentation/advancedcommerceapi/taxcode)
    public var taxCode: String

    public enum CodingKeys: CodingKey {
        case requestInfo
        case operation
        case version
        case currency
        case item
        case storefront
        case taxCode
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.requestInfo = try container.decode(AdvancedCommerceRequestInfo.self, forKey: .requestInfo)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.item = try container.decode(AdvancedCommerceOneTimeChargeItemV1.self, forKey: .item)
        self.storefront = try container.decodeIfPresent(String.self, forKey: .storefront)
        self.taxCode = try container.decode(String.self, forKey: .taxCode)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encode(self.operation, forKey: .operation)
        try container.encode(self.version, forKey: .version)
        try container.encode(self.currency, forKey: .currency)
        try container.encode(self.item, forKey: .item)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
        try container.encode(self.taxCode, forKey: .taxCode)
    }
}

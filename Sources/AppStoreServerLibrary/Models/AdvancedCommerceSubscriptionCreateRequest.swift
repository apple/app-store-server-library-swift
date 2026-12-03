// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The request data your app provides when a customer purchases an auto-renewable subscription.
///
///[SubscriptionCreateRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptioncreaterequest)
public struct AdvancedCommerceSubscriptionCreateRequest: AdvancedCommerceInAppRequest, Decodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, currency: String, items: [AdvancedCommerceSubscriptionCreateItem], displayName: String? = nil, period: AdvancedCommercePeriod? = nil, principalAppAppleId: Int64? = nil, storefront: String? = nil, taxCode: String? = nil) throws {
        try self.init(requestInfo: requestInfo, currency: currency, items: items, displayName: displayName, rawPeriod: period?.rawValue, principalAppAppleId: principalAppAppleId, storefront: storefront, taxCode: taxCode)
    }

    @_disfavoredOverload
    public init(requestInfo: AdvancedCommerceRequestInfo, currency: String, items: [AdvancedCommerceSubscriptionCreateItem], displayName: String? = nil, rawPeriod: String? = nil, principalAppAppleId: Int64? = nil, storefront: String? = nil, taxCode: String? = nil) throws {
        self.requestInfo = requestInfo
        self.currency = currency
        self.items = try HelperValidationUtils.validateItems(items)
        self.displayName = try displayName.map(HelperValidationUtils.validateDisplayName)
        self.rawPeriod = rawPeriod
        self.principalAppAppleId = principalAppAppleId
        self.storefront = storefront
        self.taxCode = taxCode
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///[SubscriptionCreateRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptioncreaterequest)
    private var operation: String {
        return "CREATE_SUBSCRIPTION"
    }

    ///A number that represents the version of the data structure or Advanced Commerce API.
    ///
    ///[version](https://developer.apple.com/documentation/advancedcommerceapi/version)
    private var version: String {
        return "2"
    }

    ///The three-letter ISO 4217 currency code for the price of a product.
    ///
    ///[currency](https://developer.apple.com/documentation/advancedcommerceapi/currency)
    public var currency: String

    ///A string with a product name that you can localize and is suitable for display to customers.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String?

    ///The data that describes a subscription item.
    ///
    ///[SubscriptionCreateItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptioncreateitem)
    public var items: [AdvancedCommerceSubscriptionCreateItem]

    ///The duration of a single cycle of an auto-renewable subscription.
    ///
    ///[period](https://developer.apple.com/documentation/advancedcommerceapi/period)
    public var period: AdvancedCommercePeriod? {
        get {
            return rawPeriod.flatMap { AdvancedCommercePeriod(rawValue: $0) }
        }
        set {
            self.rawPeriod = newValue.map { $0.rawValue }
        }
    }

    ///See ``period``
    public var rawPeriod: String?

    ///[SubscriptionCreateRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptioncreaterequest)
    public var principalAppAppleId: Int64?

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    ///A tax code that applies to a SKU.
    ///
    ///[taxCode](https://developer.apple.com/documentation/advancedcommerceapi/taxcode)
    public var taxCode: String?

    public enum CodingKeys: CodingKey {
        case requestInfo
        case operation
        case version
        case currency
        case displayName
        case items
        case period
        case principalAppAppleId
        case storefront
        case taxCode
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.requestInfo = try container.decode(AdvancedCommerceRequestInfo.self, forKey: .requestInfo)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.items = try container.decode([AdvancedCommerceSubscriptionCreateItem].self, forKey: .items)
        self.rawPeriod = try container.decodeIfPresent(String.self, forKey: .period)
        self.principalAppAppleId = try container.decodeIfPresent(Int64.self, forKey: .principalAppAppleId)
        self.storefront = try container.decodeIfPresent(String.self, forKey: .storefront)
        self.taxCode = try container.decodeIfPresent(String.self, forKey: .taxCode)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encode(self.operation, forKey: .operation)
        try container.encode(self.version, forKey: .version)
        try container.encode(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.displayName.map(HelperValidationUtils.validateDisplayName), forKey: .displayName)
        try container.encode(HelperValidationUtils.validateItems(self.items), forKey: .items)
        try container.encodeIfPresent(self.rawPeriod, forKey: .period)
        try container.encodeIfPresent(self.principalAppAppleId, forKey: .principalAppAppleId)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
        try container.encodeIfPresent(self.taxCode, forKey: .taxCode)
    }
}

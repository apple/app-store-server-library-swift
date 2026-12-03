// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The request data your app provides to make changes to an auto-renewable subscription.
///
///[SubscriptionModifyInAppRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmodifyinapprequest)
public struct AdvancedCommerceSubscriptionModifyInAppRequest: AdvancedCommerceInAppRequest, Decodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, changeItems: [AdvancedCommerceSubscriptionModifyChangeItem], currency: String, effective: AdvancedCommerceEffective, transactionId: String, displayName: String? = nil, storefront: String? = nil) throws {
        try self.init(requestInfo: requestInfo, changeItems: changeItems, currency: currency, rawEffective: effective.rawValue, transactionId: transactionId, displayName: displayName, storefront: storefront)
    }

    public init(requestInfo: AdvancedCommerceRequestInfo, changeItems: [AdvancedCommerceSubscriptionModifyChangeItem], currency: String, rawEffective: String, transactionId: String, displayName: String? = nil, storefront: String? = nil) throws {
        self.requestInfo = requestInfo
        self.changeItems = try HelperValidationUtils.validateItems(changeItems, fieldName: "changeItems")
        self.currency = currency
        self.rawEffective = rawEffective
        self.transactionId = transactionId
        self.displayName = try displayName.map(HelperValidationUtils.validateDisplayName)
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///[SubscriptionModifyInAppRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmodifyinapprequest)
    private var operation: String {
        return "MODIFY_SUBSCRIPTION"
    }

    ///A number that represents the version of the data structure or Advanced Commerce API.
    ///
    ///[version](https://developer.apple.com/documentation/advancedcommerceapi/version)
    private var version: String {
        return "2"
    }

    ///The data your app provides to change an item of an auto-renewable subscription.
    ///
    ///[SubscriptionModifyChangeItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmodifychangeitem)
    public var changeItems: [AdvancedCommerceSubscriptionModifyChangeItem]

    ///The three-letter ISO 4217 currency code for the price of a product.
    ///
    ///[currency](https://developer.apple.com/documentation/advancedcommerceapi/currency)
    public var currency: String

    ///A string with a product name that you can localize and is suitable for display to customers.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String?

    ///A string value that indicates when a requested change to an auto-renewable subscription goes into effect.
    ///
    ///[effective](https://developer.apple.com/documentation/advancedcommerceapi/effective)
    public var effective: AdvancedCommerceEffective? {
        get {
            return AdvancedCommerceEffective(rawValue: rawEffective)
        }
        set {
            self.rawEffective = newValue.map { $0.rawValue } ?? rawEffective
        }
    }

    ///See ``effective``
    public var rawEffective: String

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    ///A unique identifier that the App Store generates for a transaction.
    ///
    ///[transactionId](https://developer.apple.com/documentation/advancedcommerceapi/transactionid)
    public var transactionId: String

    public enum CodingKeys: CodingKey {
        case requestInfo
        case operation
        case version
        case changeItems
        case currency
        case displayName
        case effective
        case storefront
        case transactionId
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.requestInfo = try container.decode(AdvancedCommerceRequestInfo.self, forKey: .requestInfo)
        self.changeItems = try container.decode([AdvancedCommerceSubscriptionModifyChangeItem].self, forKey: .changeItems)
        self.currency = try container.decode(String.self, forKey: .currency)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.rawEffective = try container.decode(String.self, forKey: .effective)
        self.storefront = try container.decodeIfPresent(String.self, forKey: .storefront)
        self.transactionId = try container.decode(String.self, forKey: .transactionId)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encode(self.operation, forKey: .operation)
        try container.encode(self.version, forKey: .version)
        try container.encode(HelperValidationUtils.validateItems(self.changeItems, fieldName: "changeItems"), forKey: .changeItems)
        try container.encode(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.displayName.map(HelperValidationUtils.validateDisplayName), forKey: .displayName)
        try container.encode(self.rawEffective, forKey: .effective)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
        try container.encode(self.transactionId, forKey: .transactionId)
    }
}

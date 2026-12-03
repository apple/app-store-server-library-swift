// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The request body you provide to change the metadata of a subscription.
///
///[SubscriptionChangeMetadataRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionchangemetadatarequest)
public struct AdvancedCommerceSubscriptionChangeMetadataRequest: Decodable, Encodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, effective: AdvancedCommerceEffective, displayName: String? = nil, items: [AdvancedCommerceSubscriptionChangeMetadataItem]? = nil, storefront: String? = nil) throws {
        try self.init(requestInfo: requestInfo, rawEffective: effective.rawValue, displayName: displayName, items: items, storefront: storefront)
    }

    public init(requestInfo: AdvancedCommerceRequestInfo, rawEffective: String, displayName: String? = nil, items: [AdvancedCommerceSubscriptionChangeMetadataItem]? = nil, storefront: String? = nil) throws {
        self.requestInfo = requestInfo
        self.rawEffective = rawEffective
        self.displayName = try displayName.map(HelperValidationUtils.validateDisplayName)
        self.items = try items.map { try HelperValidationUtils.validateItems($0) }
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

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

    ///The metadata to change for an item, specifically its SKU, description, and display name.
    ///
    ///[SubscriptionChangeMetadataItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionchangemetadataitem)
    public var items: [AdvancedCommerceSubscriptionChangeMetadataItem]?

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    public enum CodingKeys: CodingKey {
        case requestInfo
        case displayName
        case effective
        case items
        case storefront
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.requestInfo = try container.decode(AdvancedCommerceRequestInfo.self, forKey: .requestInfo)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.rawEffective = try container.decode(String.self, forKey: .effective)
        self.items = try container.decodeIfPresent([AdvancedCommerceSubscriptionChangeMetadataItem].self, forKey: .items)
        self.storefront = try container.decodeIfPresent(String.self, forKey: .storefront)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encodeIfPresent(self.displayName.map(HelperValidationUtils.validateDisplayName), forKey: .displayName)
        try container.encode(self.rawEffective, forKey: .effective)
        try container.encodeIfPresent(self.items.map { try HelperValidationUtils.validateItems($0) }, forKey: .items)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
    }
}

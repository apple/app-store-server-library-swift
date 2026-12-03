// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The subscription details you provide to migrate a subscription from Apple In-App Purchase to the Advanced Commerce API, such as descriptors, items, storefront, and more.
///
///[SubscriptionMigrateRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigraterequest)
public struct AdvancedCommerceSubscriptionMigrateRequest: Decodable, Encodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, items: [AdvancedCommerceSubscriptionMigrateItem], targetProductId: String, taxCode: String, description: String? = nil, displayName: String? = nil, renewalItems: [AdvancedCommerceSubscriptionMigrateItem]? = nil, storefront: String? = nil) throws {
        self.requestInfo = requestInfo
        self.items = try HelperValidationUtils.validateItems(items)
        self.targetProductId = targetProductId
        self.taxCode = taxCode
        self.description = try description.map(HelperValidationUtils.validateDescription)
        self.displayName = try displayName.map(HelperValidationUtils.validateDisplayName)
        self.renewalItems = try renewalItems.map { try HelperValidationUtils.validateItems($0, fieldName: "renewalItems") }
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///A string you provide that describes a SKU.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String?

    ///A string with a product name that you can localize and is suitable for display to customers.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String?

    ///An array of one or more SKUs, along with descriptions and display names, that are included in the subscription.
    ///
    ///[SubscriptionMigrateItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigrateitem)
    public var items: [AdvancedCommerceSubscriptionMigrateItem]

    ///An optional array of subscription items that represents the items that renew at the next renewal period, if they differ from items.
    ///
    ///[SubscriptionMigrateItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigrateitem)
    public var renewalItems: [AdvancedCommerceSubscriptionMigrateItem]?

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    ///Your generic product ID for an auto-renewable subscription.
    ///
    ///[targetProductId](https://developer.apple.com/documentation/advancedcommerceapi/targetproductid)
    public var targetProductId: String

    ///A tax code that applies to a SKU.
    ///
    ///[taxCode](https://developer.apple.com/documentation/advancedcommerceapi/taxcode)
    public var taxCode: String

    public enum CodingKeys: CodingKey {
        case requestInfo
        case description
        case displayName
        case items
        case renewalItems
        case storefront
        case targetProductId
        case taxCode
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encodeIfPresent(self.description.map(HelperValidationUtils.validateDescription), forKey: .description)
        try container.encodeIfPresent(self.displayName.map(HelperValidationUtils.validateDisplayName), forKey: .displayName)
        try container.encode(HelperValidationUtils.validateItems(self.items), forKey: .items)
        try container.encodeIfPresent(self.renewalItems.map { try HelperValidationUtils.validateItems($0, fieldName: "renewalItems") }, forKey: .renewalItems)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
        try container.encode(self.targetProductId, forKey: .targetProductId)
        try container.encode(self.taxCode, forKey: .taxCode)
    }
}

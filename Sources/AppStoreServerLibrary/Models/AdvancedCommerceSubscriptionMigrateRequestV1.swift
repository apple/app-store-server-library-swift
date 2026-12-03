// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[SubscriptionMigrateRequestV1](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigraterequestv1)
public struct AdvancedCommerceSubscriptionMigrateRequestV1: Decodable, Encodable, Hashable, Sendable {

    public init(requestInfo: AdvancedCommerceRequestInfo, descriptors: AdvancedCommerceSubscriptionMigrateDescriptors, items: [AdvancedCommerceSubscriptionMigrateItemV1], targetProductId: String, taxCode: String, renewalItems: [AdvancedCommerceSubscriptionMigrateRenewalItem]? = nil, storefront: String? = nil) throws {
        self.requestInfo = requestInfo
        self.descriptors = descriptors
        self.items = try HelperValidationUtils.validateItems(items)
        self.targetProductId = targetProductId
        self.taxCode = taxCode
        self.renewalItems = try renewalItems.map { try HelperValidationUtils.validateItems($0, fieldName: "renewalItems") }
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///The description and display name of the subscription to migrate to that you manage.
    ///
    ///[SubscriptionMigrateDescriptors](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigratedescriptors)
    public var descriptors: AdvancedCommerceSubscriptionMigrateDescriptors

    ///[SubscriptionMigrateItemV1](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigrateitemv1)
    public var items: [AdvancedCommerceSubscriptionMigrateItemV1]

    ///The item information that replaces a migrated subscription item when the subscription renews.
    ///
    ///[SubscriptionMigrateRenewalItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigraterenewalitem)
    public var renewalItems: [AdvancedCommerceSubscriptionMigrateRenewalItem]?

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    ///A generic product identifier that represents all Advanced Commerce API products to App Store Connect, which you use when you migrate a product.
    ///
    ///[targetProductId](https://developer.apple.com/documentation/advancedcommerceapi/targetproductid)
    public var targetProductId: String

    ///A tax code that applies to a SKU.
    ///
    ///[taxCode](https://developer.apple.com/documentation/advancedcommerceapi/taxcode)
    public var taxCode: String

    public enum CodingKeys: CodingKey {
        case requestInfo
        case descriptors
        case items
        case renewalItems
        case storefront
        case targetProductId
        case taxCode
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encode(self.descriptors, forKey: .descriptors)
        try container.encode(HelperValidationUtils.validateItems(self.items), forKey: .items)
        try container.encodeIfPresent(self.renewalItems.map { try HelperValidationUtils.validateItems($0, fieldName: "renewalItems") }, forKey: .renewalItems)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
        try container.encode(self.targetProductId, forKey: .targetProductId)
        try container.encode(self.taxCode, forKey: .taxCode)
    }
}

// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The SKU, description, and display name to use for a migrated subscription item.
///
///[SubscriptionMigrateItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigrateitem)
public struct AdvancedCommerceSubscriptionMigrateItem: Decodable, Encodable, Hashable, Sendable {

    private static let minimumBundleItemsCount = 2
    private static let maximumBundleItemsCount = 15

    public enum ValidationError: Error {
        case tooFewBundleItems
        case tooManyBundleItems
    }

    public init(sku: String, description: String, displayName: String, bundleItems: [AdvancedCommerceMigrateBundleItem]? = nil, partners: [AdvancedCommercePartner]? = nil) throws {
        if let bundleItems = bundleItems {
            guard bundleItems.count >= Self.minimumBundleItemsCount else {
                throw ValidationError.tooFewBundleItems
            }
        }
        if let bundleItems = bundleItems {
            guard bundleItems.count <= Self.maximumBundleItemsCount else {
                throw ValidationError.tooManyBundleItems
            }
        }
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.description = try HelperValidationUtils.validateDescription(description)
        self.displayName = try HelperValidationUtils.validateDisplayName(displayName)
        self.bundleItems = try bundleItems.map { try HelperValidationUtils.validateItems($0, fieldName: "bundleItems") }
        self.partners = try partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }
    }

    ///The SKU to use for the migrated item.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String

    ///The description of the SKU.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String

    ///The display name of the SKU.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String

    ///[MigrateBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/migratebundleitem)
    public var bundleItems: [AdvancedCommerceMigrateBundleItem]?

    ///The identifier and name of a mini app partner associated with a purchase.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var partners: [AdvancedCommercePartner]?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case description = "description"
        case displayName = "displayName"
        case bundleItems = "bundleItems"
        case partners = "partners"
    }

    public func encode(to encoder: any Encoder) throws {
        if let bundleItems = bundleItems {
            guard bundleItems.count >= Self.minimumBundleItemsCount else {
                throw ValidationError.tooFewBundleItems
            }
        }
        if let bundleItems = bundleItems {
            guard bundleItems.count <= Self.maximumBundleItemsCount else {
                throw ValidationError.tooManyBundleItems
            }
        }
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encode(HelperValidationUtils.validateDescription(self.description), forKey: .description)
        try container.encode(HelperValidationUtils.validateDisplayName(self.displayName), forKey: .displayName)
        try container.encodeIfPresent(self.bundleItems.map { try HelperValidationUtils.validateItems($0, fieldName: "bundleItems") }, forKey: .bundleItems)
        try container.encodeIfPresent(self.partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }, forKey: .partners)
    }
}

// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The metadata to change for an item, specifically its SKU, description, and display name.
///
///[SubscriptionChangeMetadataItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionchangemetadataitem)
public struct AdvancedCommerceSubscriptionChangeMetadataItem: Decodable, Encodable, Hashable, Sendable {

    public init(currentSku: String, sku: String? = nil, bundleItems: [AdvancedCommerceChangeMetadataBundleItem]? = nil, description: String? = nil, displayName: String? = nil, partners: [AdvancedCommercePartner]? = nil, taxCode: String? = nil) throws {
        self.currentSku = try HelperValidationUtils.validateSku(currentSku, fieldName: "currentSKU")
        self.sku = try sku.map(HelperValidationUtils.validateSku)
        self.bundleItems = try bundleItems.map { try HelperValidationUtils.validateItems($0, fieldName: "bundleItems") }
        self.description = try description.map(HelperValidationUtils.validateDescription)
        self.displayName = try displayName.map(HelperValidationUtils.validateDisplayName)
        self.partners = try partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }
        self.taxCode = taxCode
    }

    ///The new SKU of the item.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String?

    ///[ChangeMetadataBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/changemetadatabundleitem)
    public var bundleItems: [AdvancedCommerceChangeMetadataBundleItem]?

    ///The original SKU of the item.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var currentSku: String

    ///The new description for the item.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String?

    ///The new display name for the item.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String?

    ///The identifier and name of a mini app partner associated with a purchase.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var partners: [AdvancedCommercePartner]?

    ///A tax code that applies to a SKU.
    ///
    ///[taxCode](https://developer.apple.com/documentation/advancedcommerceapi/taxcode)
    public var taxCode: String?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case bundleItems = "bundleItems"
        case currentSku = "currentSKU"
        case description = "description"
        case displayName = "displayName"
        case partners = "partners"
        case taxCode = "taxCode"
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.sku.map(HelperValidationUtils.validateSku), forKey: .sku)
        try container.encodeIfPresent(self.bundleItems.map { try HelperValidationUtils.validateItems($0, fieldName: "bundleItems") }, forKey: .bundleItems)
        try container.encode(HelperValidationUtils.validateSku(self.currentSku, fieldName: "currentSKU"), forKey: .currentSku)
        try container.encodeIfPresent(self.description.map(HelperValidationUtils.validateDescription), forKey: .description)
        try container.encodeIfPresent(self.displayName.map(HelperValidationUtils.validateDisplayName), forKey: .displayName)
        try container.encodeIfPresent(self.partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }, forKey: .partners)
        try container.encodeIfPresent(self.taxCode, forKey: .taxCode)
    }
}

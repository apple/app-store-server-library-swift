// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The item information that replaces a migrated subscription item when the subscription renews.
///
///[SubscriptionMigrateRenewalItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmigraterenewalitem)
public struct AdvancedCommerceSubscriptionMigrateRenewalItem: Decodable, Encodable, Hashable, Sendable {

    public init(sku: String, description: String, displayName: String, partners: [AdvancedCommercePartner]? = nil) throws {
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.description = try HelperValidationUtils.validateDescription(description)
        self.displayName = try HelperValidationUtils.validateDisplayName(displayName)
        self.partners = try partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }
    }

    ///The SKU that the subscription item renews to at the next renewal period.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String

    ///The description of the renewing SKU.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String

    ///The display name of the renewing SKU.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String

    ///The identifier and name of a mini app partner associated with a purchase.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var partners: [AdvancedCommercePartner]?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case description = "description"
        case displayName = "displayName"
        case partners = "partners"
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encode(HelperValidationUtils.validateDescription(self.description), forKey: .description)
        try container.encode(HelperValidationUtils.validateDisplayName(self.displayName), forKey: .displayName)
        try container.encodeIfPresent(self.partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }, forKey: .partners)
    }
}

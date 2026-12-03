// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[SubscriptionChangeMetadataItemV1](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionchangemetadataitemv1)
public struct AdvancedCommerceSubscriptionChangeMetadataItemV1: Decodable, Encodable, Hashable, Sendable {

    public init(currentSku: String, effective: AdvancedCommerceEffective, sku: String? = nil, description: String? = nil, displayName: String? = nil, partners: [AdvancedCommercePartner]? = nil) throws {
        try self.init(currentSku: currentSku, rawEffective: effective.rawValue, sku: sku, description: description, displayName: displayName, partners: partners)
    }

    public init(currentSku: String, rawEffective: String, sku: String? = nil, description: String? = nil, displayName: String? = nil, partners: [AdvancedCommercePartner]? = nil) throws {
        self.currentSku = try HelperValidationUtils.validateSku(currentSku, fieldName: "currentSKU")
        self.rawEffective = rawEffective
        self.sku = try sku.map(HelperValidationUtils.validateSku)
        self.description = try description.map(HelperValidationUtils.validateDescription)
        self.displayName = try displayName.map(HelperValidationUtils.validateDisplayName)
        self.partners = try partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }
    }

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String?

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var currentSku: String

    ///A string you provide that describes a SKU.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String?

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

    ///The identifier and name of a mini app partner associated with a purchase.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var partners: [AdvancedCommercePartner]?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case currentSku = "currentSKU"
        case description = "description"
        case displayName = "displayName"
        case effective = "effective"
        case partners = "partners"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.currentSku = try container.decode(String.self, forKey: .currentSku)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.rawEffective = try container.decode(String.self, forKey: .effective)
        self.partners = try container.decodeIfPresent([AdvancedCommercePartner].self, forKey: .partners)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.sku.map(HelperValidationUtils.validateSku), forKey: .sku)
        try container.encode(HelperValidationUtils.validateSku(self.currentSku, fieldName: "currentSKU"), forKey: .currentSku)
        try container.encodeIfPresent(self.description.map(HelperValidationUtils.validateDescription), forKey: .description)
        try container.encodeIfPresent(self.displayName.map(HelperValidationUtils.validateDisplayName), forKey: .displayName)
        try container.encode(self.rawEffective, forKey: .effective)
        try container.encodeIfPresent(self.partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }, forKey: .partners)
    }
}

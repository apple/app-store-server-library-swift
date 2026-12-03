// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[ChangeMetadataBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/changemetadatabundleitem)
public struct AdvancedCommerceChangeMetadataBundleItem: Decodable, Encodable, Hashable, Sendable {

    public init(currentSku: String, sku: String? = nil, description: String? = nil, displayName: String? = nil) throws {
        self.currentSku = try HelperValidationUtils.validateSku(currentSku, fieldName: "currentSKU")
        self.sku = try sku.map(HelperValidationUtils.validateSku)
        self.description = try description.map(HelperValidationUtils.validateDescription)
        self.displayName = try displayName.map(HelperValidationUtils.validateDisplayName)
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

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case currentSku = "currentSKU"
        case description = "description"
        case displayName = "displayName"
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.sku.map(HelperValidationUtils.validateSku), forKey: .sku)
        try container.encode(HelperValidationUtils.validateSku(self.currentSku, fieldName: "currentSKU"), forKey: .currentSku)
        try container.encodeIfPresent(self.description.map(HelperValidationUtils.validateDescription), forKey: .description)
        try container.encodeIfPresent(self.displayName.map(HelperValidationUtils.validateDisplayName), forKey: .displayName)
    }
}

// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[MigrateBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/migratebundleitem)
public struct AdvancedCommerceMigrateBundleItem: Decodable, Encodable, Hashable, Sendable {

    public init(sku: String, description: String, displayName: String, price: Int64, appAppleId: Int64? = nil, appleProductId: String? = nil, taxCode: String? = nil) throws {
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.description = try HelperValidationUtils.validateDescription(description)
        self.displayName = try HelperValidationUtils.validateDisplayName(displayName)
        self.price = price
        self.appAppleId = appAppleId
        self.appleProductId = appleProductId
        self.taxCode = taxCode
    }

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String

    ///[MigrateBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/migratebundleitem)
    public var appAppleId: Int64?

    ///[MigrateBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/migratebundleitem)
    public var appleProductId: String?

    ///A string you provide that describes a SKU.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String

    ///A string with a product name that you can localize and is suitable for display to customers.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String

    ///A price, in milliunits of a currency, for an Advanced Commerce API SKU.
    ///
    ///[price](https://developer.apple.com/documentation/advancedcommerceapi/price)
    public var price: Int64

    ///A tax code that applies to a SKU.
    ///
    ///[taxCode](https://developer.apple.com/documentation/advancedcommerceapi/taxcode)
    public var taxCode: String?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case appAppleId = "appAppleId"
        case appleProductId = "appleProductId"
        case description = "description"
        case displayName = "displayName"
        case price = "price"
        case taxCode = "taxCode"
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encodeIfPresent(self.appAppleId, forKey: .appAppleId)
        try container.encodeIfPresent(self.appleProductId, forKey: .appleProductId)
        try container.encode(HelperValidationUtils.validateDescription(self.description), forKey: .description)
        try container.encode(HelperValidationUtils.validateDisplayName(self.displayName), forKey: .displayName)
        try container.encode(self.price, forKey: .price)
        try container.encodeIfPresent(self.taxCode, forKey: .taxCode)
    }
}

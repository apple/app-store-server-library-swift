// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[ModifyBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/modifybundleitem)
public struct AdvancedCommerceModifyBundleItem: Decodable, Encodable, Hashable, Sendable {

    public init(currentSku: String, description: String, displayName: String, price: Int64, sku: String? = nil, appAppleId: Int64? = nil, appleProductId: String? = nil, previousTransactionId: String? = nil, taxCode: String? = nil) throws {
        self.currentSku = try HelperValidationUtils.validateSku(currentSku, fieldName: "currentSKU")
        self.description = try HelperValidationUtils.validateDescription(description)
        self.displayName = try HelperValidationUtils.validateDisplayName(displayName)
        self.price = price
        self.sku = try sku.map(HelperValidationUtils.validateSku)
        self.appAppleId = appAppleId
        self.appleProductId = appleProductId
        self.previousTransactionId = previousTransactionId
        self.taxCode = taxCode
    }

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String?

    ///[ModifyBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/modifybundleitem)
    public var appAppleId: Int64?

    ///[ModifyBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/modifybundleitem)
    public var appleProductId: String?

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var currentSku: String

    ///A string you provide that describes a SKU.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String

    ///A string with a product name that you can localize and is suitable for display to customers.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String

    ///A unique identifier that the App Store generates for a transaction.
    ///
    ///[transactionId](https://developer.apple.com/documentation/advancedcommerceapi/transactionid)
    public var previousTransactionId: String?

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
        case currentSku = "currentSKU"
        case description = "description"
        case displayName = "displayName"
        case previousTransactionId = "previousTransactionId"
        case price = "price"
        case taxCode = "taxCode"
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.sku.map(HelperValidationUtils.validateSku), forKey: .sku)
        try container.encodeIfPresent(self.appAppleId, forKey: .appAppleId)
        try container.encodeIfPresent(self.appleProductId, forKey: .appleProductId)
        try container.encode(HelperValidationUtils.validateSku(self.currentSku, fieldName: "currentSKU"), forKey: .currentSku)
        try container.encode(HelperValidationUtils.validateDescription(self.description), forKey: .description)
        try container.encode(HelperValidationUtils.validateDisplayName(self.displayName), forKey: .displayName)
        try container.encodeIfPresent(self.previousTransactionId, forKey: .previousTransactionId)
        try container.encode(self.price, forKey: .price)
        try container.encodeIfPresent(self.taxCode, forKey: .taxCode)
    }
}

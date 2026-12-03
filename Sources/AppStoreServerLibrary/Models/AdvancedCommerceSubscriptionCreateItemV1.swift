// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[SubscriptionCreateItemV1](https://developer.apple.com/documentation/advancedcommerceapi/subscriptioncreateitemv1)
public struct AdvancedCommerceSubscriptionCreateItemV1: Decodable, Encodable, Hashable, Sendable {

    public init(sku: String, description: String, displayName: String, offer: AdvancedCommerceOfferV1? = nil, partners: [AdvancedCommercePartner]? = nil, price: Int64? = nil) throws {
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.description = try HelperValidationUtils.validateDescription(description)
        self.displayName = try HelperValidationUtils.validateDisplayName(displayName)
        self.offer = offer
        self.partners = try partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }
        self.price = price
    }

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String

    ///A string you provide that describes a SKU.
    ///
    ///[description](https://developer.apple.com/documentation/advancedcommerceapi/description)
    public var description: String

    ///A string with a product name that you can localize and is suitable for display to customers.
    ///
    ///[displayName](https://developer.apple.com/documentation/advancedcommerceapi/displayname)
    public var displayName: String

    ///[OfferV1](https://developer.apple.com/documentation/advancedcommerceapi/offerv1)
    public var offer: AdvancedCommerceOfferV1?

    ///The identifier and name of a mini app partner associated with a purchase.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var partners: [AdvancedCommercePartner]?

    ///A price, in milliunits of a currency, for an Advanced Commerce API SKU.
    ///
    ///[price](https://developer.apple.com/documentation/advancedcommerceapi/price)
    public var price: Int64?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case description = "description"
        case displayName = "displayName"
        case offer = "offer"
        case partners = "partners"
        case price = "price"
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encode(HelperValidationUtils.validateDescription(self.description), forKey: .description)
        try container.encode(HelperValidationUtils.validateDisplayName(self.displayName), forKey: .displayName)
        try container.encodeIfPresent(self.offer, forKey: .offer)
        try container.encodeIfPresent(self.partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }, forKey: .partners)
        try container.encodeIfPresent(self.price, forKey: .price)
    }
}

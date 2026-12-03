// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The data that describes a subscription item.
///
///[SubscriptionCreateItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptioncreateitem)
public struct AdvancedCommerceSubscriptionCreateItem: Decodable, Encodable, Hashable, Sendable {

    private static let minimumFinalQuantity: Int32 = 1
    private static let maximumSeatPriceTiersCount = 5

    public enum ValidationError: Error {
        case finalQuantityOutOfRange
        case tooManySeatPriceTiers
    }

    public init(sku: String, description: String, displayName: String, bundleItems: [AdvancedCommerceBundleItem]? = nil, finalQuantity: Int32? = nil, isUnbundleable: Bool? = nil, offer: AdvancedCommerceOffer? = nil, partners: [AdvancedCommercePartner]? = nil, period: AdvancedCommercePeriod? = nil, previousTransactionId: String? = nil, price: Int64? = nil, seatPriceTiers: [AdvancedCommerceSeatPriceTier]? = nil, taxCode: String? = nil) throws {
        try self.init(sku: sku, description: description, displayName: displayName, bundleItems: bundleItems, finalQuantity: finalQuantity, isUnbundleable: isUnbundleable, offer: offer, partners: partners, rawPeriod: period?.rawValue, previousTransactionId: previousTransactionId, price: price, seatPriceTiers: seatPriceTiers, taxCode: taxCode)
    }

    @_disfavoredOverload
    public init(sku: String, description: String, displayName: String, bundleItems: [AdvancedCommerceBundleItem]? = nil, finalQuantity: Int32? = nil, isUnbundleable: Bool? = nil, offer: AdvancedCommerceOffer? = nil, partners: [AdvancedCommercePartner]? = nil, rawPeriod: String? = nil, previousTransactionId: String? = nil, price: Int64? = nil, seatPriceTiers: [AdvancedCommerceSeatPriceTier]? = nil, taxCode: String? = nil) throws {
        if let finalQuantity = finalQuantity {
            guard finalQuantity >= Self.minimumFinalQuantity else {
                throw ValidationError.finalQuantityOutOfRange
            }
        }
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count <= Self.maximumSeatPriceTiersCount else {
                throw ValidationError.tooManySeatPriceTiers
            }
        }
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.description = try HelperValidationUtils.validateDescription(description)
        self.displayName = try HelperValidationUtils.validateDisplayName(displayName)
        self.bundleItems = try bundleItems.map { try HelperValidationUtils.validateItems($0, fieldName: "bundleItems") }
        self.finalQuantity = finalQuantity
        self.isUnbundleable = isUnbundleable
        self.offer = offer
        self.partners = try partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }
        self.rawPeriod = rawPeriod
        self.previousTransactionId = previousTransactionId
        self.price = price
        self.seatPriceTiers = try seatPriceTiers.map { try HelperValidationUtils.validateItems($0, fieldName: "seatPriceTiers") }
        self.taxCode = taxCode
    }

    ///The item’s product identifier, which you define.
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

    ///[BundleItem](https://developer.apple.com/documentation/advancedcommerceapi/bundleitem)
    public var bundleItems: [AdvancedCommerceBundleItem]?

    ///The number of seats for an item that a customer buys as a multiseat purchase.
    ///
    ///[finalQuantity](https://developer.apple.com/documentation/advancedcommerceapi/finalquantity)
    public var finalQuantity: Int32?

    ///[SubscriptionCreateItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptioncreateitem)
    public var isUnbundleable: Bool?

    ///A discount offer for an auto-renewable subscription.
    ///
    ///[Offer](https://developer.apple.com/documentation/advancedcommerceapi/offer)
    public var offer: AdvancedCommerceOffer?

    ///The identifier and name of a mini app partner associated with a purchase.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var partners: [AdvancedCommercePartner]?

    ///The duration of a single cycle of an auto-renewable subscription.
    ///
    ///[period](https://developer.apple.com/documentation/advancedcommerceapi/period)
    public var period: AdvancedCommercePeriod? {
        get {
            return rawPeriod.flatMap { AdvancedCommercePeriod(rawValue: $0) }
        }
        set {
            self.rawPeriod = newValue.map { $0.rawValue }
        }
    }

    ///See ``period``
    public var rawPeriod: String?

    ///A unique identifier that the App Store generates for a transaction.
    ///
    ///[transactionId](https://developer.apple.com/documentation/advancedcommerceapi/transactionid)
    public var previousTransactionId: String?

    ///The price of the item.
    ///
    ///[price](https://developer.apple.com/documentation/advancedcommerceapi/price)
    public var price: Int64?

    ///The volume price tiers for an item that a customer buys as a multiseat purchase, from the most expensive tier to the least expensive.
    ///
    ///[SeatPriceTier](https://developer.apple.com/documentation/advancedcommerceapi/seatpricetier)
    public var seatPriceTiers: [AdvancedCommerceSeatPriceTier]?

    ///A tax code that applies to a SKU.
    ///
    ///[taxCode](https://developer.apple.com/documentation/advancedcommerceapi/taxcode)
    public var taxCode: String?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case description = "description"
        case displayName = "displayName"
        case bundleItems = "bundleItems"
        case finalQuantity = "finalQuantity"
        case isUnbundleable = "isUnbundleable"
        case offer = "offer"
        case partners = "partners"
        case period = "period"
        case previousTransactionId = "previousTransactionId"
        case price = "price"
        case seatPriceTiers = "seatPriceTiers"
        case taxCode = "taxCode"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sku = try container.decode(String.self, forKey: .sku)
        self.description = try container.decode(String.self, forKey: .description)
        self.displayName = try container.decode(String.self, forKey: .displayName)
        self.bundleItems = try container.decodeIfPresent([AdvancedCommerceBundleItem].self, forKey: .bundleItems)
        self.finalQuantity = try container.decodeIfPresent(Int32.self, forKey: .finalQuantity)
        self.isUnbundleable = try container.decodeIfPresent(Bool.self, forKey: .isUnbundleable)
        self.offer = try container.decodeIfPresent(AdvancedCommerceOffer.self, forKey: .offer)
        self.partners = try container.decodeIfPresent([AdvancedCommercePartner].self, forKey: .partners)
        self.rawPeriod = try container.decodeIfPresent(String.self, forKey: .period)
        self.previousTransactionId = try container.decodeIfPresent(String.self, forKey: .previousTransactionId)
        self.price = try container.decodeIfPresent(Int64.self, forKey: .price)
        self.seatPriceTiers = try container.decodeIfPresent([AdvancedCommerceSeatPriceTier].self, forKey: .seatPriceTiers)
        self.taxCode = try container.decodeIfPresent(String.self, forKey: .taxCode)
    }

    public func encode(to encoder: any Encoder) throws {
        if let finalQuantity = finalQuantity {
            guard finalQuantity >= Self.minimumFinalQuantity else {
                throw ValidationError.finalQuantityOutOfRange
            }
        }
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count <= Self.maximumSeatPriceTiersCount else {
                throw ValidationError.tooManySeatPriceTiers
            }
        }
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encode(HelperValidationUtils.validateDescription(self.description), forKey: .description)
        try container.encode(HelperValidationUtils.validateDisplayName(self.displayName), forKey: .displayName)
        try container.encodeIfPresent(self.bundleItems.map { try HelperValidationUtils.validateItems($0, fieldName: "bundleItems") }, forKey: .bundleItems)
        try container.encodeIfPresent(self.finalQuantity, forKey: .finalQuantity)
        try container.encodeIfPresent(self.isUnbundleable, forKey: .isUnbundleable)
        try container.encodeIfPresent(self.offer, forKey: .offer)
        try container.encodeIfPresent(self.partners.map { try HelperValidationUtils.validateItems($0, fieldName: "partners") }, forKey: .partners)
        try container.encodeIfPresent(self.rawPeriod, forKey: .period)
        try container.encodeIfPresent(self.previousTransactionId, forKey: .previousTransactionId)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.seatPriceTiers.map { try HelperValidationUtils.validateItems($0, fieldName: "seatPriceTiers") }, forKey: .seatPriceTiers)
        try container.encodeIfPresent(self.taxCode, forKey: .taxCode)
    }
}

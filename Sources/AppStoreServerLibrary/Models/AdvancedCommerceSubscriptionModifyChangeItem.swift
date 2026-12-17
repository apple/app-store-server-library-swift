// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The data your app provides to change an item of an auto-renewable subscription.
///
///[SubscriptionModifyChangeItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionmodifychangeitem)
public struct AdvancedCommerceSubscriptionModifyChangeItem: Decodable, Encodable, Hashable, Sendable {

    private static let minimumFinalQuantity: Int32 = 1
    private static let minimumSeatPriceTiersCount = 1
    private static let maximumSeatPriceTiersCount = 5

    public enum ValidationError: Error {
        case finalQuantityOutOfRange
        case tooFewSeatPriceTiers
        case tooManySeatPriceTiers
    }

    public init(currentSku: String, description: String, displayName: String, period: AdvancedCommercePeriod, taxCode: String, sku: String? = nil, bundleItems: [AdvancedCommerceModifyBundleItem]? = nil, finalQuantity: Int32? = nil, offer: AdvancedCommerceOffer? = nil, partners: [AdvancedCommercePartner]? = nil, price: Int64? = nil, seatPriceTiers: [AdvancedCommerceSeatPriceTier]? = nil, transactionId: String? = nil) throws {
        try self.init(currentSku: currentSku, description: description, displayName: displayName, rawPeriod: period.rawValue, taxCode: taxCode, sku: sku, bundleItems: bundleItems, finalQuantity: finalQuantity, offer: offer, partners: partners, price: price, seatPriceTiers: seatPriceTiers, transactionId: transactionId)
    }

    public init(currentSku: String, description: String, displayName: String, rawPeriod: String, taxCode: String, sku: String? = nil, bundleItems: [AdvancedCommerceModifyBundleItem]? = nil, finalQuantity: Int32? = nil, offer: AdvancedCommerceOffer? = nil, partners: [AdvancedCommercePartner]? = nil, price: Int64? = nil, seatPriceTiers: [AdvancedCommerceSeatPriceTier]? = nil, transactionId: String? = nil) throws {
        if let finalQuantity = finalQuantity {
            guard finalQuantity >= Self.minimumFinalQuantity else {
                throw ValidationError.finalQuantityOutOfRange
            }
        }
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count >= Self.minimumSeatPriceTiersCount else {
                throw ValidationError.tooFewSeatPriceTiers
            }
        }
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count <= Self.maximumSeatPriceTiersCount else {
                throw ValidationError.tooManySeatPriceTiers
            }
        }
        self.currentSku = try HelperValidationUtils.validateSku(currentSku, fieldName: "currentSKU")
        self.description = try HelperValidationUtils.validateDescription(description)
        self.displayName = try HelperValidationUtils.validateDisplayName(displayName)
        self.rawPeriod = rawPeriod
        self.taxCode = taxCode
        self.sku = try sku.map(HelperValidationUtils.validateSku)
        self.bundleItems = bundleItems
        self.finalQuantity = finalQuantity
        self.offer = offer
        self.partners = partners
        self.price = price
        self.seatPriceTiers = seatPriceTiers
        self.transactionId = transactionId
    }

    ///A new SKU for the item.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String?

    ///[ModifyBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/modifybundleitem)
    public var bundleItems: [AdvancedCommerceModifyBundleItem]?

    ///The item’s current SKU.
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

    ///The total number of seats for an item that a customer buys as a multiseat purchase, after the change.
    ///
    ///[finalQuantity](https://developer.apple.com/documentation/advancedcommerceapi/finalquantity)
    public var finalQuantity: Int32?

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
            return AdvancedCommercePeriod(rawValue: rawPeriod)
        }
        set {
            self.rawPeriod = newValue.map { $0.rawValue } ?? rawPeriod
        }
    }

    ///See ``period``
    public var rawPeriod: String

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
    public var taxCode: String

    ///The transaction identifier of the subscription to change.
    ///
    ///[transactionId](https://developer.apple.com/documentation/advancedcommerceapi/transactionid)
    public var transactionId: String?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case bundleItems = "bundleItems"
        case currentSku = "currentSKU"
        case description = "description"
        case displayName = "displayName"
        case finalQuantity = "finalQuantity"
        case offer = "offer"
        case partners = "partners"
        case period = "period"
        case price = "price"
        case seatPriceTiers = "seatPriceTiers"
        case taxCode = "taxCode"
        case transactionId = "transactionId"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.bundleItems = try container.decodeIfPresent([AdvancedCommerceModifyBundleItem].self, forKey: .bundleItems)
        self.currentSku = try container.decode(String.self, forKey: .currentSku)
        self.description = try container.decode(String.self, forKey: .description)
        self.displayName = try container.decode(String.self, forKey: .displayName)
        self.finalQuantity = try container.decodeIfPresent(Int32.self, forKey: .finalQuantity)
        self.offer = try container.decodeIfPresent(AdvancedCommerceOffer.self, forKey: .offer)
        self.partners = try container.decodeIfPresent([AdvancedCommercePartner].self, forKey: .partners)
        self.rawPeriod = try container.decode(String.self, forKey: .period)
        self.price = try container.decodeIfPresent(Int64.self, forKey: .price)
        self.seatPriceTiers = try container.decodeIfPresent([AdvancedCommerceSeatPriceTier].self, forKey: .seatPriceTiers)
        self.taxCode = try container.decode(String.self, forKey: .taxCode)
        self.transactionId = try container.decodeIfPresent(String.self, forKey: .transactionId)
    }

    public func encode(to encoder: any Encoder) throws {
        if let finalQuantity = finalQuantity {
            guard finalQuantity >= Self.minimumFinalQuantity else {
                throw ValidationError.finalQuantityOutOfRange
            }
        }
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count >= Self.minimumSeatPriceTiersCount else {
                throw ValidationError.tooFewSeatPriceTiers
            }
        }
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count <= Self.maximumSeatPriceTiersCount else {
                throw ValidationError.tooManySeatPriceTiers
            }
        }
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.sku.map(HelperValidationUtils.validateSku), forKey: .sku)
        try container.encodeIfPresent(self.bundleItems, forKey: .bundleItems)
        try container.encode(HelperValidationUtils.validateSku(self.currentSku, fieldName: "currentSKU"), forKey: .currentSku)
        try container.encode(HelperValidationUtils.validateDescription(self.description), forKey: .description)
        try container.encode(HelperValidationUtils.validateDisplayName(self.displayName), forKey: .displayName)
        try container.encodeIfPresent(self.finalQuantity, forKey: .finalQuantity)
        try container.encodeIfPresent(self.offer, forKey: .offer)
        try container.encodeIfPresent(self.partners, forKey: .partners)
        try container.encode(self.rawPeriod, forKey: .period)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.seatPriceTiers, forKey: .seatPriceTiers)
        try container.encode(self.taxCode, forKey: .taxCode)
        try container.encodeIfPresent(self.transactionId, forKey: .transactionId)
    }
}

// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[advancedCommerceRenewalItem](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerenewalitem)
public struct AdvancedCommerceRenewalItem: Decodable, Encodable, Hashable, Sendable {

    private static let maximumSeatRenewalPriceTiersCount = 5

    public enum ValidationError: Error {
        case tooManySeatRenewalPriceTiers
    }

    public init(sku: String? = nil, bundleItem: AdvancedCommerceBundleItem? = nil, description: String? = nil, displayName: String? = nil, offer: AdvancedCommerceOffer? = nil, partners: [AdvancedCommercePartner]? = nil, price: Int64? = nil, priceIncreaseInfo: AdvancedCommercePriceIncreaseInfo? = nil, seatRenewalPriceTiers: [AdvancedCommerceSeatPriceTier]? = nil) throws {
        if let seatRenewalPriceTiers = seatRenewalPriceTiers {
            guard seatRenewalPriceTiers.count <= Self.maximumSeatRenewalPriceTiersCount else {
                throw ValidationError.tooManySeatRenewalPriceTiers
            }
        }
        self.sku = sku
        self.bundleItem = bundleItem
        self.description = description
        self.displayName = displayName
        self.offer = offer
        self.partners = partners
        self.price = price
        self.priceIncreaseInfo = priceIncreaseInfo
        self.seatRenewalPriceTiers = seatRenewalPriceTiers
    }

    ///[advancedCommerceSKU](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercesku)
    public var sku: String?

    ///[advancedCommerceBundleItem](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercebundleitem)
    public var bundleItem: AdvancedCommerceBundleItem?

    ///[advancedCommerceDescription](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercedescription)
    public var description: String?

    ///[advancedCommerceDisplayName](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercedisplayname)
    public var displayName: String?

    ///[advancedCommerceOffer](https://developer.apple.com/documentation/appstoreserverapi/advancedcommerceoffer)
    public var offer: AdvancedCommerceOffer?

    ///[advancedCommercePartners](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercepartners)
    public var partners: [AdvancedCommercePartner]?

    ///[advancedCommercePrice](https://developer.apple.com/documentation/appstoreserverapi/advancedcommerceprice)
    public var price: Int64?

    ///[advancedCommercePriceIncreaseInfo](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercepriceincreaseinfo)
    public var priceIncreaseInfo: AdvancedCommercePriceIncreaseInfo?

    ///The price tiers that your app provides for the seats of an Advanced Commerce subscription item.
    ///
    ///[advancedCommerceSeatPriceTiers](https://developer.apple.com/documentation/appstoreserverapi/advancedcommerceseatpricetiers)
    public var seatRenewalPriceTiers: [AdvancedCommerceSeatPriceTier]?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case bundleItem = "bundleItem"
        case description = "description"
        case displayName = "displayName"
        case offer = "offer"
        case partners = "partners"
        case price = "price"
        case priceIncreaseInfo = "priceIncreaseInfo"
        case seatRenewalPriceTiers = "seatRenewalPriceTiers"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sku = try container.decodeIfPresent(String.self, forKey: .sku)
        self.bundleItem = try container.decodeIfPresent(AdvancedCommerceBundleItem.self, forKey: .bundleItem)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        self.offer = try container.decodeIfPresent(AdvancedCommerceOffer.self, forKey: .offer)
        self.partners = try container.decodeIfPresent([AdvancedCommercePartner].self, forKey: .partners)
        self.price = try container.decodeIfPresent(Int64.self, forKey: .price)
        self.priceIncreaseInfo = try container.decodeIfPresent(AdvancedCommercePriceIncreaseInfo.self, forKey: .priceIncreaseInfo)
        self.seatRenewalPriceTiers = try container.decodeIfPresent([AdvancedCommerceSeatPriceTier].self, forKey: .seatRenewalPriceTiers)
        if let seatRenewalPriceTiers = seatRenewalPriceTiers {
            guard seatRenewalPriceTiers.count <= Self.maximumSeatRenewalPriceTiersCount else {
                throw ValidationError.tooManySeatRenewalPriceTiers
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if let seatRenewalPriceTiers = seatRenewalPriceTiers {
            guard seatRenewalPriceTiers.count <= Self.maximumSeatRenewalPriceTiersCount else {
                throw ValidationError.tooManySeatRenewalPriceTiers
            }
        }
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.sku, forKey: .sku)
        try container.encodeIfPresent(self.bundleItem, forKey: .bundleItem)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.displayName, forKey: .displayName)
        try container.encodeIfPresent(self.offer, forKey: .offer)
        try container.encodeIfPresent(self.partners, forKey: .partners)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.priceIncreaseInfo, forKey: .priceIncreaseInfo)
        try container.encodeIfPresent(self.seatRenewalPriceTiers, forKey: .seatRenewalPriceTiers)
    }
}

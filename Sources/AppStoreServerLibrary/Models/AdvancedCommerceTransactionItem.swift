// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation

///[advancedCommerceTransactionItem](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercetransactionitem)
public struct AdvancedCommerceTransactionItem: Decodable, Encodable, Hashable, Sendable {

    private static let maximumSeatPriceTiersCount = 5

    public enum ValidationError: Error {
        case tooManySeatPriceTiers
    }

    public init(sku: String? = nil, bundleItem: AdvancedCommerceBundleItem? = nil, description: String? = nil, displayName: String? = nil, offer: AdvancedCommerceOffer? = nil, partners: [AdvancedCommercePartner]? = nil, price: Int64? = nil, refunds: [AdvancedCommerceRefund]? = nil, revocationDate: Date? = nil, seatPriceTiers: [AdvancedCommerceSeatPriceTier]? = nil) throws {
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count <= Self.maximumSeatPriceTiersCount else {
                throw ValidationError.tooManySeatPriceTiers
            }
        }
        self.sku = sku
        self.bundleItem = bundleItem
        self.description = description
        self.displayName = displayName
        self.offer = offer
        self.partners = partners
        self.price = price
        self.refunds = refunds
        self.revocationDate = revocationDate
        self.seatPriceTiers = seatPriceTiers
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

    ///[advancedCommerceRefunds](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerefunds)
    public var refunds: [AdvancedCommerceRefund]?

    ///The UNIX time, in milliseconds, that the App Store refunded the transaction or revoked it from Family Sharing.
    ///
    ///[revocationDate](https://developer.apple.com/documentation/appstoreserverapi/revocationdate)
    public var revocationDate: Date?

    ///The price tiers that your app provides for the seats of an Advanced Commerce subscription item.
    ///
    ///[advancedCommerceSeatPriceTiers](https://developer.apple.com/documentation/appstoreserverapi/advancedcommerceseatpricetiers)
    public var seatPriceTiers: [AdvancedCommerceSeatPriceTier]?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case bundleItem = "bundleItem"
        case description = "description"
        case displayName = "displayName"
        case offer = "offer"
        case partners = "partners"
        case price = "price"
        case refunds = "refunds"
        case revocationDate = "revocationDate"
        case seatPriceTiers = "seatPriceTiers"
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
        self.refunds = try container.decodeIfPresent([AdvancedCommerceRefund].self, forKey: .refunds)
        self.revocationDate = try container.decodeIfPresent(Double.self, forKey: .revocationDate).map { Date(timeIntervalSince1970: $0 / 1000.0) }
        self.seatPriceTiers = try container.decodeIfPresent([AdvancedCommerceSeatPriceTier].self, forKey: .seatPriceTiers)
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count <= Self.maximumSeatPriceTiersCount else {
                throw ValidationError.tooManySeatPriceTiers
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if let seatPriceTiers = seatPriceTiers {
            guard seatPriceTiers.count <= Self.maximumSeatPriceTiersCount else {
                throw ValidationError.tooManySeatPriceTiers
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
        try container.encodeIfPresent(self.refunds, forKey: .refunds)
        try container.encodeIfPresent(self.revocationDate.map { ($0.timeIntervalSince1970 * 1000.0).rounded(.towardZero) }, forKey: .revocationDate)
        try container.encodeIfPresent(self.seatPriceTiers, forKey: .seatPriceTiers)
    }
}

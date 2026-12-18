// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The data your app provides to change a subscription price.
///
///[SubscriptionPriceChangeItem](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionpricechangeitem)
public struct AdvancedCommerceSubscriptionPriceChangeItem: Decodable, Encodable, Hashable, Sendable {

    private static let minimumSeatPriceTiersCount = 1
    private static let maximumSeatPriceTiersCount = 5

    public enum ValidationError: Error {
        case tooFewSeatPriceTiers
        case tooManySeatPriceTiers
    }

    public init(sku: String, price: Int64? = nil, seatPriceTiers: [AdvancedCommerceSeatPriceTier]? = nil) throws {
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
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.price = price
        self.seatPriceTiers = seatPriceTiers
    }

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String

    ///The new price of the item.
    ///
    ///[price](https://developer.apple.com/documentation/advancedcommerceapi/price)
    public var price: Int64?

    ///The new volume price tiers for an item that a customer buys as a multiseat purchase, from the most expensive tier to the least expensive.
    ///
    ///[SeatPriceTier](https://developer.apple.com/documentation/advancedcommerceapi/seatpricetier)
    public var seatPriceTiers: [AdvancedCommerceSeatPriceTier]?

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case price = "price"
        case seatPriceTiers = "seatPriceTiers"
    }

    public func encode(to encoder: any Encoder) throws {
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
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.seatPriceTiers, forKey: .seatPriceTiers)
    }
}

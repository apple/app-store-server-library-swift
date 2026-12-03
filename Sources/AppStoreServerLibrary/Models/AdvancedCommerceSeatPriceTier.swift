// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///A volume price tier for a subscription item that a customer buys as a multiseat purchase.
///
///[advancedCommerceSeatPriceTier](https://developer.apple.com/documentation/appstoreserverapi/advancedcommerceseatpricetier)
///[SeatPriceTier](https://developer.apple.com/documentation/advancedcommerceapi/seatpricetier)
public struct AdvancedCommerceSeatPriceTier: Decodable, Encodable, Hashable, Sendable {

    private static let minimumMaximumSeatQuantity: Int32 = 1

    public enum ValidationError: Error {
        case maximumSeatQuantityOutOfRange
    }

    public init(price: Int64, maximumSeatQuantity: Int32? = nil) throws {
        if let maximumSeatQuantity = maximumSeatQuantity {
            guard maximumSeatQuantity >= Self.minimumMaximumSeatQuantity else {
                throw ValidationError.maximumSeatQuantityOutOfRange
            }
        }
        self.price = price
        self.maximumSeatQuantity = maximumSeatQuantity
    }

    ///The number of seats in the tier.
    ///
    ///[SeatPriceTier](https://developer.apple.com/documentation/advancedcommerceapi/seatpricetier)
    public var maximumSeatQuantity: Int32?

    ///The price per seat for the tier, in milliunits of the currency.
    ///
    ///[price](https://developer.apple.com/documentation/advancedcommerceapi/price)
    public var price: Int64

    public enum CodingKeys: CodingKey {
        case maximumSeatQuantity
        case price
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.maximumSeatQuantity = try container.decodeIfPresent(Int32.self, forKey: .maximumSeatQuantity)
        self.price = try container.decode(Int64.self, forKey: .price)
        if let maximumSeatQuantity = maximumSeatQuantity {
            guard maximumSeatQuantity >= Self.minimumMaximumSeatQuantity else {
                throw ValidationError.maximumSeatQuantityOutOfRange
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if let maximumSeatQuantity = maximumSeatQuantity {
            guard maximumSeatQuantity >= Self.minimumMaximumSeatQuantity else {
                throw ValidationError.maximumSeatQuantityOutOfRange
            }
        }
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.maximumSeatQuantity, forKey: .maximumSeatQuantity)
        try container.encode(self.price, forKey: .price)
    }
}

// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///A price per seat, and the number of seats at that price, in a subscription that a customer buys as a multiseat purchase.
///
///[MultiSeatPriceTier](https://developer.apple.com/documentation/appstoreserverapi/multiseatpricetier)
public struct MultiSeatPriceTier: Decodable, Encodable, Hashable, Sendable {

    public init(price: Int64? = nil, quantity: Int32? = nil) {
        self.price = price
        self.quantity = quantity
    }

    ///The price per seat, in milliunits of the currency, for this tier.
    ///
    ///[tierPrice](https://developer.apple.com/documentation/appstoreserverapi/tierprice)
    public var price: Int64?

    ///The number of seats at this tier’s price.
    ///
    ///[tierQuantity](https://developer.apple.com/documentation/appstoreserverapi/tierquantity)
    public var quantity: Int32?
}

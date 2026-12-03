// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///Information about the seats in the next renewal of a subscription that renews as a multiseat purchase.
///
///[RenewalMultiSeatInfo](https://developer.apple.com/documentation/appstoreserverapi/renewalmultiseatinfo)
public struct RenewalMultiSeatInfo: Decodable, Encodable, Hashable, Sendable {

    public init(renewalPriceTiers: [MultiSeatPriceTier]? = nil) {
        self.renewalPriceTiers = renewalPriceTiers
    }

    ///An array of price tiers, each containing a price per seat and the number of seats at that price for the next renewal.
    ///
    ///[MultiSeatPriceTier](https://developer.apple.com/documentation/appstoreserverapi/multiseatpricetier)
    public var renewalPriceTiers: [MultiSeatPriceTier]?
}

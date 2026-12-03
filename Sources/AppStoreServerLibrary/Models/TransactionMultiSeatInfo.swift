// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///Information about the seats in a transaction for a subscription that a customer buys as a multiseat purchase.
///
///[TransactionMultiSeatInfo](https://developer.apple.com/documentation/appstoreserverapi/transactionmultiseatinfo)
public struct TransactionMultiSeatInfo: Decodable, Encodable, Hashable, Sendable {

    public init(invitationManagement: InvitationManagement? = nil, priceTiers: [MultiSeatPriceTier]? = nil, revokedSeatQuantity: Int32? = nil) {
        self.init(rawInvitationManagement: invitationManagement?.rawValue, priceTiers: priceTiers, revokedSeatQuantity: revokedSeatQuantity)
    }

    @_disfavoredOverload
    public init(rawInvitationManagement: String? = nil, priceTiers: [MultiSeatPriceTier]? = nil, revokedSeatQuantity: Int32? = nil) {
        self.rawInvitationManagement = rawInvitationManagement
        self.priceTiers = priceTiers
        self.revokedSeatQuantity = revokedSeatQuantity
    }

    ///A value that indicates whether Apple or your app hosts the invitations to the seats of the purchase.
    ///
    ///[invitationManagement](https://developer.apple.com/documentation/appstoreserverapi/invitationmanagement)
    public var invitationManagement: InvitationManagement? {
        get {
            return rawInvitationManagement.flatMap { InvitationManagement(rawValue: $0) }
        }
        set {
            self.rawInvitationManagement = newValue.map { $0.rawValue }
        }
    }

    ///See ``invitationManagement``
    public var rawInvitationManagement: String?

    ///An array of price tiers, each containing a price per seat and the number of seats in this transaction at that price.
    ///
    ///[MultiSeatPriceTier](https://developer.apple.com/documentation/appstoreserverapi/multiseatpricetier)
    public var priceTiers: [MultiSeatPriceTier]?

    ///The number of seats in this transaction that a seat-based refund revoked.
    ///
    ///[revokedSeatQuantity](https://developer.apple.com/documentation/appstoreserverapi/revokedseatquantity)
    public var revokedSeatQuantity: Int32?

    public enum CodingKeys: CodingKey {
        case invitationManagement
        case priceTiers
        case revokedSeatQuantity
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.rawInvitationManagement = try container.decodeIfPresent(String.self, forKey: .invitationManagement)
        self.priceTiers = try container.decodeIfPresent([MultiSeatPriceTier].self, forKey: .priceTiers)
        self.revokedSeatQuantity = try container.decodeIfPresent(Int32.self, forKey: .revokedSeatQuantity)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.rawInvitationManagement, forKey: .invitationManagement)
        try container.encodeIfPresent(self.priceTiers, forKey: .priceTiers)
        try container.encodeIfPresent(self.revokedSeatQuantity, forKey: .revokedSeatQuantity)
    }
}

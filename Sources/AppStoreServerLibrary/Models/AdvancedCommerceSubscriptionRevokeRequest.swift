// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The request body you provide to terminate a subscription and all its items immediately, or to revoke unclaimed seats from a multiseat purchase.
///
///[SubscriptionRevokeRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionrevokerequest)
public struct AdvancedCommerceSubscriptionRevokeRequest: Decodable, Encodable, Hashable, Sendable {

    private static let minimumRevokeSeatQuantity: Int32 = 1

    public enum ValidationError: Error {
        case revokeSeatQuantityOutOfRange
    }

    public init(requestInfo: AdvancedCommerceRequestInfo, refundReason: AdvancedCommerceRefundReason, refundRiskingPreference: Bool, refundType: AdvancedCommerceRefundType, revokeSeatQuantity: Int32? = nil, storefront: String? = nil) throws {
        try self.init(requestInfo: requestInfo, rawRefundReason: refundReason.rawValue, refundRiskingPreference: refundRiskingPreference, rawRefundType: refundType.rawValue, revokeSeatQuantity: revokeSeatQuantity, storefront: storefront)
    }

    public init(requestInfo: AdvancedCommerceRequestInfo, rawRefundReason: String, refundRiskingPreference: Bool, rawRefundType: String, revokeSeatQuantity: Int32? = nil, storefront: String? = nil) throws {
        if let revokeSeatQuantity = revokeSeatQuantity {
            guard revokeSeatQuantity >= Self.minimumRevokeSeatQuantity else {
                throw ValidationError.revokeSeatQuantityOutOfRange
            }
        }
        self.requestInfo = requestInfo
        self.rawRefundReason = rawRefundReason
        self.refundRiskingPreference = refundRiskingPreference
        self.rawRefundType = rawRefundType
        self.revokeSeatQuantity = revokeSeatQuantity
        self.storefront = storefront
    }

    ///The metadata to include in server requests.
    ///
    ///[RequestInfo](https://developer.apple.com/documentation/advancedcommerceapi/requestinfo)
    public var requestInfo: AdvancedCommerceRequestInfo

    ///A reason to request a refund.
    ///
    ///[refundReason](https://developer.apple.com/documentation/advancedcommerceapi/refundreason)
    public var refundReason: AdvancedCommerceRefundReason? {
        get {
            return AdvancedCommerceRefundReason(rawValue: rawRefundReason)
        }
        set {
            self.rawRefundReason = newValue.map { $0.rawValue } ?? rawRefundReason
        }
    }

    ///See ``refundReason``
    public var rawRefundReason: String

    ///A Boolean value that indicates whether the App Store asks you for consumption data to help inform the refund decision.
    ///
    ///[refundRiskingPreference](https://developer.apple.com/documentation/advancedcommerceapi/refundriskingpreference)
    public var refundRiskingPreference: Bool

    ///[SubscriptionRevokeRequest](https://developer.apple.com/documentation/advancedcommerceapi/subscriptionrevokerequest)
    public var refundType: AdvancedCommerceRefundType? {
        get {
            return AdvancedCommerceRefundType(rawValue: rawRefundType)
        }
        set {
            self.rawRefundType = newValue.map { $0.rawValue } ?? rawRefundType
        }
    }

    ///See ``refundType``
    public var rawRefundType: String

    ///The number of unclaimed seats to revoke from a subscription that a customer buys as a multiseat purchase.
    ///
    ///[revokeSeatQuantity](https://developer.apple.com/documentation/advancedcommerceapi/revokeseatquantity)
    public var revokeSeatQuantity: Int32?

    ///A three-letter code that represents the country or region associated with the App Store storefront.
    ///
    ///[storefront](https://developer.apple.com/documentation/advancedcommerceapi/storefront)
    public var storefront: String?

    public enum CodingKeys: CodingKey {
        case requestInfo
        case refundReason
        case refundRiskingPreference
        case refundType
        case revokeSeatQuantity
        case storefront
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.requestInfo = try container.decode(AdvancedCommerceRequestInfo.self, forKey: .requestInfo)
        self.rawRefundReason = try container.decode(String.self, forKey: .refundReason)
        self.refundRiskingPreference = try container.decode(Bool.self, forKey: .refundRiskingPreference)
        self.rawRefundType = try container.decode(String.self, forKey: .refundType)
        self.revokeSeatQuantity = try container.decodeIfPresent(Int32.self, forKey: .revokeSeatQuantity)
        self.storefront = try container.decodeIfPresent(String.self, forKey: .storefront)
    }

    public func encode(to encoder: any Encoder) throws {
        if let revokeSeatQuantity = revokeSeatQuantity {
            guard revokeSeatQuantity >= Self.minimumRevokeSeatQuantity else {
                throw ValidationError.revokeSeatQuantityOutOfRange
            }
        }
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.requestInfo, forKey: .requestInfo)
        try container.encode(self.rawRefundReason, forKey: .refundReason)
        try container.encode(self.refundRiskingPreference, forKey: .refundRiskingPreference)
        try container.encode(self.rawRefundType, forKey: .refundType)
        try container.encodeIfPresent(self.revokeSeatQuantity, forKey: .revokeSeatQuantity)
        try container.encodeIfPresent(self.storefront, forKey: .storefront)
    }
}

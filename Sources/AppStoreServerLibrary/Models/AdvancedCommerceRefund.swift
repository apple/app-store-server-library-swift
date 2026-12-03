// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation

///[advancedCommerceRefund](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerefund)
public struct AdvancedCommerceRefund: Decodable, Encodable, Hashable, Sendable {

    public init(refundAmount: Int64? = nil, refundDate: Date? = nil, refundReason: AdvancedCommerceRefundReason? = nil, refundType: AdvancedCommerceRefundType? = nil, revokedSeatQuantity: Int32? = nil) {
        self.init(refundAmount: refundAmount, refundDate: refundDate, rawRefundReason: refundReason?.rawValue, rawRefundType: refundType?.rawValue, revokedSeatQuantity: revokedSeatQuantity)
    }

    @_disfavoredOverload
    public init(refundAmount: Int64? = nil, refundDate: Date? = nil, rawRefundReason: String? = nil, rawRefundType: String? = nil, revokedSeatQuantity: Int32? = nil) {
        self.refundAmount = refundAmount
        self.refundDate = refundDate
        self.rawRefundReason = rawRefundReason
        self.rawRefundType = rawRefundType
        self.revokedSeatQuantity = revokedSeatQuantity
    }

    ///[advancedCommerceRefundAmount](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerefundamount)
    public var refundAmount: Int64?

    ///[advancedCommerceRefundDate](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerefunddate)
    public var refundDate: Date?

    ///[advancedCommerceRefundReason](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerefundreason)
    public var refundReason: AdvancedCommerceRefundReason? {
        get {
            return rawRefundReason.flatMap { AdvancedCommerceRefundReason(rawValue: $0) }
        }
        set {
            self.rawRefundReason = newValue.map { $0.rawValue }
        }
    }

    ///See ``refundReason``
    public var rawRefundReason: String?

    ///[advancedCommerceRefundType](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerefundtype)
    public var refundType: AdvancedCommerceRefundType? {
        get {
            return rawRefundType.flatMap { AdvancedCommerceRefundType(rawValue: $0) }
        }
        set {
            self.rawRefundType = newValue.map { $0.rawValue }
        }
    }

    ///See ``refundType``
    public var rawRefundType: String?

    ///The number of seats that a refund revoked from an Advanced Commerce subscription.
    ///
    ///[advancedCommerceRevokedSeatQuantity](https://developer.apple.com/documentation/appstoreserverapi/advancedcommercerevokedseatquantity)
    public var revokedSeatQuantity: Int32?

    public enum CodingKeys: CodingKey {
        case refundAmount
        case refundDate
        case refundReason
        case refundType
        case revokedSeatQuantity
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.refundAmount = try container.decodeIfPresent(Int64.self, forKey: .refundAmount)
        self.refundDate = try container.decodeIfPresent(Double.self, forKey: .refundDate).map { Date(timeIntervalSince1970: $0 / 1000.0) }
        self.rawRefundReason = try container.decodeIfPresent(String.self, forKey: .refundReason)
        self.rawRefundType = try container.decodeIfPresent(String.self, forKey: .refundType)
        self.revokedSeatQuantity = try container.decodeIfPresent(Int32.self, forKey: .revokedSeatQuantity)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.refundAmount, forKey: .refundAmount)
        try container.encodeIfPresent(self.refundDate.map { ($0.timeIntervalSince1970 * 1000.0).rounded(.towardZero) }, forKey: .refundDate)
        try container.encodeIfPresent(self.rawRefundReason, forKey: .refundReason)
        try container.encodeIfPresent(self.rawRefundType, forKey: .refundType)
        try container.encodeIfPresent(self.revokedSeatQuantity, forKey: .revokedSeatQuantity)
    }
}

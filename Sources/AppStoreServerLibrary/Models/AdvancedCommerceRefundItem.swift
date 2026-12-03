// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///Information about the item to refund, such as its SKU, the type of refund, and whether to revoke entitlement.
///
///[RefundItem](https://developer.apple.com/documentation/advancedcommerceapi/refunditem)
public struct AdvancedCommerceRefundItem: Decodable, Encodable, Hashable, Sendable {

    public init(sku: String, refundReason: AdvancedCommerceRefundReason, refundType: AdvancedCommerceRefundType, revoke: Bool, refundAmount: Int64? = nil) throws {
        try self.init(sku: sku, rawRefundReason: refundReason.rawValue, rawRefundType: refundType.rawValue, revoke: revoke, refundAmount: refundAmount)
    }

    public init(sku: String, rawRefundReason: String, rawRefundType: String, revoke: Bool, refundAmount: Int64? = nil) throws {
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.rawRefundReason = rawRefundReason
        self.rawRefundType = rawRefundType
        self.revoke = revoke
        self.refundAmount = refundAmount
    }

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String

    ///A refund amount, in milliunits of the currency.
    ///
    ///[refundAmount](https://developer.apple.com/documentation/advancedcommerceapi/refundamount)
    public var refundAmount: Int64?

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

    ///[RefundItem](https://developer.apple.com/documentation/advancedcommerceapi/refunditem)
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

    ///[RefundItem](https://developer.apple.com/documentation/advancedcommerceapi/refunditem)
    public var revoke: Bool

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case refundAmount = "refundAmount"
        case refundReason = "refundReason"
        case refundType = "refundType"
        case revoke = "revoke"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sku = try container.decode(String.self, forKey: .sku)
        self.refundAmount = try container.decodeIfPresent(Int64.self, forKey: .refundAmount)
        self.rawRefundReason = try container.decode(String.self, forKey: .refundReason)
        self.rawRefundType = try container.decode(String.self, forKey: .refundType)
        self.revoke = try container.decode(Bool.self, forKey: .revoke)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encodeIfPresent(self.refundAmount, forKey: .refundAmount)
        try container.encode(self.rawRefundReason, forKey: .refundReason)
        try container.encode(self.rawRefundType, forKey: .refundType)
        try container.encode(self.revoke, forKey: .revoke)
    }
}

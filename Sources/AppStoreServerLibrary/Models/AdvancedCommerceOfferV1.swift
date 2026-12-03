// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[OfferV1](https://developer.apple.com/documentation/advancedcommerceapi/offerv1)
public struct AdvancedCommerceOfferV1: Decodable, Encodable, Hashable, Sendable {

    public init(period: AdvancedCommerceOfferPeriod, periodCount: Int32, price: Int64, reason: AdvancedCommerceOfferReason) throws {
        try self.init(rawPeriod: period.rawValue, periodCount: periodCount, price: price, rawReason: reason.rawValue)
    }

    public init(rawPeriod: String, periodCount: Int32, price: Int64, rawReason: String) throws {
        self.rawPeriod = rawPeriod
        self.periodCount = try HelperValidationUtils.validatePeriodCount(periodCount)
        self.price = price
        self.rawReason = rawReason
    }

    ///[OfferV1](https://developer.apple.com/documentation/advancedcommerceapi/offerv1)
    public var period: AdvancedCommerceOfferPeriod? {
        get {
            return AdvancedCommerceOfferPeriod(rawValue: rawPeriod)
        }
        set {
            self.rawPeriod = newValue.map { $0.rawValue } ?? rawPeriod
        }
    }

    ///See ``period``
    public var rawPeriod: String

    ///[OfferV1](https://developer.apple.com/documentation/advancedcommerceapi/offerv1)
    public var periodCount: Int32

    ///A price, in milliunits of a currency, for an Advanced Commerce API SKU.
    ///
    ///[price](https://developer.apple.com/documentation/advancedcommerceapi/price)
    public var price: Int64

    ///[OfferV1](https://developer.apple.com/documentation/advancedcommerceapi/offerv1)
    public var reason: AdvancedCommerceOfferReason? {
        get {
            return AdvancedCommerceOfferReason(rawValue: rawReason)
        }
        set {
            self.rawReason = newValue.map { $0.rawValue } ?? rawReason
        }
    }

    ///See ``reason``
    public var rawReason: String

    public enum CodingKeys: CodingKey {
        case period
        case periodCount
        case price
        case reason
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.rawPeriod = try container.decode(String.self, forKey: .period)
        self.periodCount = try container.decode(Int32.self, forKey: .periodCount)
        self.price = try container.decode(Int64.self, forKey: .price)
        self.rawReason = try container.decode(String.self, forKey: .reason)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.rawPeriod, forKey: .period)
        try container.encode(HelperValidationUtils.validatePeriodCount(self.periodCount), forKey: .periodCount)
        try container.encode(self.price, forKey: .price)
        try container.encode(self.rawReason, forKey: .reason)
    }
}

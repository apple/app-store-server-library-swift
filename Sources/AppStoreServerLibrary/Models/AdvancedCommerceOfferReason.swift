// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[Offer](https://developer.apple.com/documentation/advancedcommerceapi/offer)
///[OfferV1](https://developer.apple.com/documentation/advancedcommerceapi/offerv1)
public enum AdvancedCommerceOfferReason: String, Decodable, Encodable, Hashable, Sendable {
    case acquisition = "ACQUISITION"
    case winBack = "WIN_BACK"
    case retention = "RETENTION"
}

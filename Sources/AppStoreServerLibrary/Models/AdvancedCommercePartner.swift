// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The identifier and name of a mini app partner associated with a purchase.
///
///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
public struct AdvancedCommercePartner: Decodable, Encodable, Hashable, Sendable {

    public init(id: String, name: String) {
        self.id = id
        self.name = name
    }

    ///The unique identifier you set for the mini app partner.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var id: String

    ///The name of the mini app partner.
    ///
    ///[Partner](https://developer.apple.com/documentation/advancedcommerceapi/partner)
    public var name: String
}

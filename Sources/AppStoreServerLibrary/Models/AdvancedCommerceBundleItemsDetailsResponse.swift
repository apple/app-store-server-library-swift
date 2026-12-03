// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[BundleItemsDetailsResponse](https://developer.apple.com/documentation/advancedcommerceapi/bundleitemsdetailsresponse)
public struct AdvancedCommerceBundleItemsDetailsResponse: Decodable, Encodable, Hashable, Sendable {

    public init(items: [AdvancedCommerceBundleItemsDetailsItem]) {
        self.items = items
    }

    ///[BundleItemsDetailsItem](https://developer.apple.com/documentation/advancedcommerceapi/bundleitemsdetailsitem)
    public var items: [AdvancedCommerceBundleItemsDetailsItem]
}

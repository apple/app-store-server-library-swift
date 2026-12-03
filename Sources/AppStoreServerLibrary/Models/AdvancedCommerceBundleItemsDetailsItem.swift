// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///[BundleItemsDetailsItem](https://developer.apple.com/documentation/advancedcommerceapi/bundleitemsdetailsitem)
public struct AdvancedCommerceBundleItemsDetailsItem: Decodable, Encodable, Hashable, Sendable {

    public init(sku: String, bundleItems: [AdvancedCommerceBundleItemsDetailsBundleItem], isUnbundleable: Bool) throws {
        self.sku = try HelperValidationUtils.validateSku(sku)
        self.bundleItems = bundleItems
        self.isUnbundleable = isUnbundleable
    }

    ///The product identifier of an Apple In-App Purchase product you manage in your own system.
    ///
    ///[SKU](https://developer.apple.com/documentation/advancedcommerceapi/sku)
    public var sku: String

    ///[BundleItemsDetailsBundleItem](https://developer.apple.com/documentation/advancedcommerceapi/bundleitemsdetailsbundleitem)
    public var bundleItems: [AdvancedCommerceBundleItemsDetailsBundleItem]

    ///[BundleItemsDetailsItem](https://developer.apple.com/documentation/advancedcommerceapi/bundleitemsdetailsitem)
    public var isUnbundleable: Bool

    public enum CodingKeys: String, CodingKey {
        case sku = "SKU"
        case bundleItems = "bundleItems"
        case isUnbundleable = "isUnbundleable"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sku = try HelperValidationUtils.validateSku(container.decode(String.self, forKey: .sku))
        self.bundleItems = try container.decode([AdvancedCommerceBundleItemsDetailsBundleItem].self, forKey: .bundleItems)
        self.isUnbundleable = try container.decode(Bool.self, forKey: .isUnbundleable)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(HelperValidationUtils.validateSku(self.sku), forKey: .sku)
        try container.encode(self.bundleItems, forKey: .bundleItems)
        try container.encode(self.isUnbundleable, forKey: .isUnbundleable)
    }
}

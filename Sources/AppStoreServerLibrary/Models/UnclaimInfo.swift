// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation

///The payload data that identifies the seat claims the App Store unclaimed in a group subscription that uses developer-hosted invitations.
///
///[unclaimInfo](https://developer.apple.com/documentation/appstoreservernotifications/unclaiminfo)
public struct UnclaimInfo: Decodable, Encodable, Hashable, Sendable {

    public init(appAppleId: Int64? = nil, bundleId: String? = nil, environment: AppStoreEnvironment? = nil, originalTransactionId: String? = nil, unclaimSeatIds: [UUID]? = nil) {
        self.init(appAppleId: appAppleId, bundleId: bundleId, rawEnvironment: environment?.rawValue, originalTransactionId: originalTransactionId, unclaimSeatIds: unclaimSeatIds)
    }

    @_disfavoredOverload
    public init(appAppleId: Int64? = nil, bundleId: String? = nil, rawEnvironment: String? = nil, originalTransactionId: String? = nil, unclaimSeatIds: [UUID]? = nil) {
        self.appAppleId = appAppleId
        self.bundleId = bundleId
        self.rawEnvironment = rawEnvironment
        self.originalTransactionId = originalTransactionId
        self.unclaimSeatIds = unclaimSeatIds
    }

    ///The unique identifier of the app that the notification applies to.
    ///
    ///[appAppleId](https://developer.apple.com/documentation/appstoreservernotifications/appappleid)
    public var appAppleId: Int64?

    ///The bundle identifier of the app.
    ///
    ///[bundleId](https://developer.apple.com/documentation/appstoreservernotifications/bundleid)
    public var bundleId: String?

    ///The server environment that the notification applies to, either sandbox or production.
    ///
    ///[environment](https://developer.apple.com/documentation/appstoreservernotifications/environment)
    public var environment: AppStoreEnvironment? {
        get {
            return rawEnvironment.flatMap { AppStoreEnvironment(rawValue: $0) }
        }
        set {
            self.rawEnvironment = newValue.map { $0.rawValue }
        }
    }

    ///See ``environment``
    public var rawEnvironment: String?

    ///The original transaction identifier of the group purchaser’s subscription.
    ///
    ///[originalTransactionId](https://developer.apple.com/documentation/appstoreservernotifications/originaltransactionid)
    public var originalTransactionId: String?

    ///An array of the identifiers of the seat claims that the App Store unclaimed.
    ///
    ///[unclaimSeatIds](https://developer.apple.com/documentation/appstoreservernotifications/unclaimseatids)
    public var unclaimSeatIds: [UUID]?

    public enum CodingKeys: CodingKey {
        case appAppleId
        case bundleId
        case environment
        case originalTransactionId
        case unclaimSeatIds
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appAppleId = try container.decodeIfPresent(Int64.self, forKey: .appAppleId)
        self.bundleId = try container.decodeIfPresent(String.self, forKey: .bundleId)
        self.rawEnvironment = try container.decodeIfPresent(String.self, forKey: .environment)
        self.originalTransactionId = try container.decodeIfPresent(String.self, forKey: .originalTransactionId)
        self.unclaimSeatIds = try container.decodeIfPresent([UUID].self, forKey: .unclaimSeatIds)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.appAppleId, forKey: .appAppleId)
        try container.encodeIfPresent(self.bundleId, forKey: .bundleId)
        try container.encodeIfPresent(self.rawEnvironment, forKey: .environment)
        try container.encodeIfPresent(self.originalTransactionId, forKey: .originalTransactionId)
        try container.encodeIfPresent(self.unclaimSeatIds, forKey: .unclaimSeatIds)
    }
}

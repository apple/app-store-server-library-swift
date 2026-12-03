// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation

///A response that contains the identifier of a seat claim.
///
///[ClaimSeatResponse](https://developer.apple.com/documentation/appstoreserverapi/claimseatresponse)
public struct ClaimSeatResponse: Decodable, Encodable, Hashable, Sendable {

    public init(seatClaimId: UUID? = nil) {
        self.seatClaimId = seatClaimId
    }

    ///The identifier of the seat claim that the request created.
    ///
    ///[seatClaimId](https://developer.apple.com/documentation/appstoreserverapi/seatclaimid)
    public var seatClaimId: UUID?

    public enum CodingKeys: CodingKey {
        case seatClaimId
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.seatClaimId?.uuidString.lowercased(), forKey: .seatClaimId)
    }
}

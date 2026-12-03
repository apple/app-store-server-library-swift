// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation

///A response that contains the seat counts and the seat claims of a group subscription that uses developer-hosted invitations.
///
///[GetSeatInfoResponse](https://developer.apple.com/documentation/appstoreserverapi/getseatinforesponse)
public struct GetSeatInfoResponse: Decodable, Encodable, Hashable, Sendable {

    public init(availableSeatCount: Int32? = nil, totalSeatCount: Int32? = nil, assignedSeatClaimIds: [UUID]? = nil) {
        self.availableSeatCount = availableSeatCount
        self.totalSeatCount = totalSeatCount
        self.assignedSeatClaimIds = assignedSeatClaimIds
    }

    ///The number of seats that are available to claim.
    ///
    ///[availableSeatCount](https://developer.apple.com/documentation/appstoreserverapi/availableseatcount)
    public var availableSeatCount: Int32?

    ///The total number of seats in the subscription.
    ///
    ///[totalSeatCount](https://developer.apple.com/documentation/appstoreserverapi/totalseatcount)
    public var totalSeatCount: Int32?

    ///An array of the identifiers of the active seat claims.
    ///
    ///[seatClaimId](https://developer.apple.com/documentation/appstoreserverapi/seatclaimid)
    public var assignedSeatClaimIds: [UUID]?
}

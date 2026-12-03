// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The request body that contains the information to claim a seat in a group subscription that uses developer-hosted invitations.
///
///[ClaimSeatRequest](https://developer.apple.com/documentation/appstoreserverapi/claimseatrequest)
public struct ClaimSeatRequest: Decodable, Encodable, Hashable, Sendable {

    private static let maximumRequestIdentifierLength = 128

    public enum ValidationError: Error {
        case requestIdentifierTooLong
    }

    public init(requestIdentifier: String, appTransactionId: String? = nil) throws {
        guard requestIdentifier.unicodeScalars.count <= Self.maximumRequestIdentifierLength else {
            throw ValidationError.requestIdentifierTooLong
        }
        self.requestIdentifier = requestIdentifier
        self.appTransactionId = appTransactionId
    }

    ///A unique identifier you generate for the claim, which makes the request safe to repeat.
    ///
    ///[requestIdentifier](https://developer.apple.com/documentation/appstoreserverapi/requestidentifier)
    public var requestIdentifier: String

    ///The app transaction identifier of the customer who occupies the seat.
    ///
    ///[appTransactionId](https://developer.apple.com/documentation/appstoreserverapi/apptransactionid)
    public var appTransactionId: String?
}

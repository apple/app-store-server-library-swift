// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The request body that contains the app transaction identifier of the customer who occupies a claimed seat.
///
///[AssociateSeatRequest](https://developer.apple.com/documentation/appstoreserverapi/associateseatrequest)
public struct AssociateSeatRequest: Decodable, Encodable, Hashable, Sendable {

    public init(appTransactionId: String) {
        self.appTransactionId = appTransactionId
    }

    ///The app transaction identifier of the customer who occupies the seat.
    ///
    ///[appTransactionId](https://developer.apple.com/documentation/appstoreserverapi/apptransactionid)
    public var appTransactionId: String
}

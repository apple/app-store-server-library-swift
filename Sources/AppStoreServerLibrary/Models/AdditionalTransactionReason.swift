// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///The reason that more than one transaction represents a subscription period.
///
///[additionalTransactionReason](https://developer.apple.com/documentation/appstoreserverapi/additionaltransactionreason)
public enum AdditionalTransactionReason: String, Decodable, Encodable, Hashable, Sendable {
    ///The group purchaser added seats to the subscription during the period.
    case seatAddition = "SEAT_ADDITION"
}

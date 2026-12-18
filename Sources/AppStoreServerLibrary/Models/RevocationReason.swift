// Copyright (c) 2023 Apple Inc. Licensed under MIT License.

///The reason for a revoked transaction.
///
///[revocationReason](https://developer.apple.com/documentation/appstoreserverapi/revocationreason)
public enum RevocationReason: Int32, Decodable, Encodable, Hashable, Sendable {
    ///The App Store refunded the transaction for other reasons, for example, an accidental purchase.
    case refundedForOtherReason = 0

    ///The App Store refunded the transaction due to an actual or perceived issue within your app.
    case refundedDueToIssue = 1

    ///The App Store refunded the transaction because the customer upgraded to a subscription bundle that includes this product.
    case refundedDueToBundleUpgrade = 2
}

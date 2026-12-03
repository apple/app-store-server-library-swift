// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

///A value that indicates whether Apple or your app hosts the invitations to the seats of a multiseat purchase.
///
///[invitationManagement](https://developer.apple.com/documentation/appstoreserverapi/invitationmanagement)
public enum InvitationManagement: String, Decodable, Encodable, Hashable, Sendable {
    ///The subscription uses invitations that Apple hosts.
    case apple = "APPLE"

    ///The subscription uses invitations that your app hosts.
    case developer = "DEVELOPER"
}

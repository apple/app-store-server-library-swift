# Changelog

## Version 7.0.0
- Fix compile errors in the README usage examples [https://github.com/apple/app-store-server-library-swift/pull/130] from @ZayanKhan-12
- Add the Retry-After header value to API errors [https://github.com/apple/app-store-server-library-swift/pull/136]
- Incorporate changes for App Store Server Notifications v2.17 [https://github.com/apple/app-store-server-library-swift/pull/135]
- Add Advanced Commerce API client calls [https://github.com/apple/app-store-server-library-swift/pull/138]
- Incorporate changes for App Store Server API v1.22, and align the models with the documentation [https://github.com/apple/app-store-server-library-swift/pull/140]
  - Fields the documentation marks as required are now non-optional, and decoding fails when one is missing, which is a breaking change
  - Initializers take required fields, then optional fields, each in the order of the documentation, which changes the argument order of several initializers and is a breaking change
  - APIError has one case per error code, and the old case names are removed, which is a breaking change
  - ReceiptUtility.extractTransactionId now throws ReceiptUtility.ReceiptError for a malformed receipt instead of returning nil, which is a breaking change
  - Date fields always encode and decode as milliseconds; ExternalPurchaseToken.tokenCreationDate and PromotionalOfferSignatureV1.timestamp are now Date, AdvancedCommerceRequestRefundItem.refundAmount is now Int64, and PerformanceTestResponse.requestId and the getPerformanceTestResults parameter are now UUID, which is a breaking change
  - The deprecated DeliveryStatusV1.didNotDeliverDueToIngameCurrencyChange and SendAttemptResult.unsuportedCharset aliases are removed, which is a breaking change
  - Documented limits are checked when a request is built and when a response is decoded
  - Path parameters are percent-encoded, and a path with an empty, "." or ".." segment fails without sending a request
- Incorporate changes for App Store Server API v1.23 through v1.25, Advanced Commerce API v1.3 and Retention Messaging API v1.6 [https://github.com/apple/app-store-server-library-swift/pull/142] from @riyazpanjwani
  - The Advanced Commerce API models use the V2 shapes under their existing names, the V1 shapes are new ...V1 types, and the V1 client calls are new ...V1 methods, which is a breaking change
- Widen the accepted versions of the swift-crypto dependency [https://github.com/apple/app-store-server-library-swift/pull/141] from @simonjbeaumont
- Incorporate changes for App Store Server API v1.26, Retention Messaging API v1.7 and new Advanced Commerce API error codes [https://github.com/apple/app-store-server-library-swift/pull/145]
  - Optional lists may be empty
  - Enum cases follow the order of the documentation in ImageSize, NotificationTypeV2, RevocationReason, SendAttemptResult and Subtype

## Version 6.0.0
- Incorporate changes for Advanced Commerce API, Retention Messaging API 1.5 and App Store Server API v1.21 [https://github.com/apple/app-store-server-library-swift/pull/121] [https://github.com/apple/app-store-server-library-swift/pull/122] from @riyazpanjwani
- Incorporate changes for App Store Server API v1.20 [https://github.com/apple/app-store-server-library-swift/pull/124] from @riyazpanjwani
  - A change in transactionId to anyTransactionId creates a breaking change for clients
- Incorporate changes for Retention Messaging API v1.3 and 1.4 [https://github.com/apple/app-store-server-library-swift/pull/119]

## Version 5.0.0
- Incorporate changes for App Store Server API v1.19 [https://github.com/apple/app-store-server-library-swift/pull/112] from @riyazpanjwani
  - This changes ConsumptionRequest and several dependent types to the V2 variant, while the V1 version was created as a new type, to align with documentation, which is a breaking change
- Update chain verification to use .shared HTTPClient [https://github.com/apple/app-store-server-library-swift/pull/114] from @ptoffy
- JWS Signature Creators were updated to be Sendable [https://github.com/apple/app-store-server-library-swift/pull/111] from @sebastianmarr

## Version 4.0.0
- Support Retention Messaging API [https://github.com/apple/app-store-server-library-swift/pull/101]
  - This changes internal details of AppStoreServerAPIClient, which is a breaking change for subclassing clients
- Incorporate changes for App Store Server API v1.17 [https://github.com/apple/app-store-server-library-swift/pull/102] from @riyazpanjwani
- Add a new VerificationError case for retryable OCSP network failures [https://github.com/apple/app-store-server-library-swift/pull/104]
- Incorporate changes for App Store Server API v1.18 [https://github.com/apple/app-store-server-library-swift/pull/106] from @izanger
  - This changes OfferType's case subscriptionOfferCode to offerCode, which is a breaking change
- Fix Base64URL decoding [https://github.com/apple/app-store-server-library-swift/pull/107] from @shimastripe

## Version 3.1.0
- Incorporate changes for App Store Server API v1.16 [https://github.com/apple/app-store-server-library-swift/pull/89]
- Update Swift docs to v6 [https://github.com/apple/app-store-server-library-swift/pull/85]

## Version 3.0.0
- Incorporate changes for App Store Server API v1.15 and App Store Server Notifications v2.15 [https://github.com/apple/app-store-server-library-swift/pull/82]
- Add verified chain caching to improve performance [https://github.com/apple/app-store-server-library-swift/pull/80]
- Rename Environment -> AppStoreEnvironment [https://github.com/apple/app-store-server-library-swift/pull/81]
  - This change is a breaking change
- Rename Data -> NotificationData to deconflict with Foundation.Data [https://github.com/apple/app-store-server-library-swift/pull/79]
  - This change is a breaking change
- Move to Swift and Swift Tools Version 6 [https://github.com/apple/app-store-server-library-swift/pull/78]
  - This change is a breaking change
- Update to JWTKit5 [https://github.com/apple/app-store-server-library-swift/pull/68] from @dimitribouniol
- Make data models conform to Sendable [https://github.com/apple/app-store-server-library-swift/pull/64] from @shimastripe

## Version 2.3.0
- Incorporate changes for App Store Server API v1.13 and App Store Server Notifications v2.13 [https://github.com/apple/app-store-server-library-swift/pull/61]
- Resolve issue where a Date passed as an input that contained a microsecond portion would cause an API exception [https://github.com/apple/app-store-server-library-swift/pull/62]

## Version 2.2.0
- Incorporate changes for App Store Server API v1.12 and App Store Server Notifications v2.12 [https://github.com/apple/app-store-server-library-swift/pull/57]
- Improve README installation code [https://github.com/apple/app-store-server-library-swift/pull/56] from @philmodin
- Send an empty string for appAccountToken in ConsumptionRequest when the value is omitted and move to in-line Encodable/Decodable parsing [https://github.com/apple/app-store-server-library-swift/pull/54]

## Version 2.1.0
- Incorporate changes for App Store Server API v1.11 and App Store Server Notifications v2.11 [https://github.com/apple/app-store-server-library-swift/pull/49]
- Various documentation and quality of life improvements, including contributions from @Fidetro

## Version 2.0.0
- Incorporate changes for App Store Server API v1.10.1 [https://github.com/apple/app-store-server-library-swift/pull/42]
  - This change is a breaking change, as the datatype of the price field has changed from Int32? to Int64?

## Version 1.1.0
- Support App Store Server Notifications v2.10 [https://github.com/apple/app-store-server-library-swift/pull/37]
- Require appAppleId in SignedDataVerifier for the Production environment from @shimastripe [https://github.com/apple/app-store-server-library-swift/pull/35]

## Version 1.0.2
- Limit platforms to supported platforms [https://github.com/apple/app-store-server-library-swift/pull/29]

## Version 1.0.1
- Add public constructors to all models [https://github.com/apple/app-store-server-library-swift/pull/26]

## Version 1.0.0
- Add status field to the data model [https://github.com/apple/app-store-server-library-swift/pull/7]
- Adding new error codes from App Store Server API v1.9 [https://github.com/apple/app-store-server-library-swift/pull/9]
- Adding new fields from App Store Server API v1.10 [https://github.com/apple/app-store-server-library-swift/pull/12]
- Migrate to AsyncHTTPClient [https://github.com/apple/app-store-server-library-swift/pull/15]
- Add support for LocalTesting and Xcode environments [https://github.com/apple/app-store-server-library-swift/pull/19]
- Allow reading unknown enum values [https://github.com/apple/app-store-server-library-swift/pull/20]
- Add errorMessage to APIException [https://github.com/apple/app-store-server-library-swift/pull/21]

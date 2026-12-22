// Copyright (c) 2026 Apple Inc. Licensed under MIT License.

import Foundation
import Testing
@testable import AppStoreServerLibrary

struct AdvancedCommerceModelsTests {

    @Test func advancedCommercePeriod() throws {
        #expect("P1W" == AdvancedCommercePeriod.p1W.rawValue)
        #expect("P1M" == AdvancedCommercePeriod.p1M.rawValue)
        #expect("P2M" == AdvancedCommercePeriod.p2M.rawValue)
        #expect("P3M" == AdvancedCommercePeriod.p3M.rawValue)
        #expect("P6M" == AdvancedCommercePeriod.p6M.rawValue)
        #expect("P1Y" == AdvancedCommercePeriod.p1Y.rawValue)

        #expect(AdvancedCommercePeriod.p1W == AdvancedCommercePeriod(rawValue: "P1W"))
        #expect(AdvancedCommercePeriod.p1M == AdvancedCommercePeriod(rawValue: "P1M"))
        #expect(AdvancedCommercePeriod.p1Y == AdvancedCommercePeriod(rawValue: "P1Y"))
        #expect(AdvancedCommercePeriod(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePeriod.p1W)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePeriod.p1M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePeriod.p2M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePeriod.p3M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePeriod.p6M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePeriod.p1Y)
    }

    @Test func advancedCommerceReason() throws {
        #expect("UPGRADE" == AdvancedCommerceReason.upgrade.rawValue)
        #expect("DOWNGRADE" == AdvancedCommerceReason.downgrade.rawValue)
        #expect("APPLY_OFFER" == AdvancedCommerceReason.applyOffer.rawValue)

        #expect(AdvancedCommerceReason.upgrade == AdvancedCommerceReason(rawValue: "UPGRADE"))
        #expect(AdvancedCommerceReason.downgrade == AdvancedCommerceReason(rawValue: "DOWNGRADE"))
        #expect(AdvancedCommerceReason.applyOffer == AdvancedCommerceReason(rawValue: "APPLY_OFFER"))
        #expect(AdvancedCommerceReason(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceReason.upgrade)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceReason.downgrade)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceReason.applyOffer)
    }

    @Test func advancedCommerceRefundReason() throws {
        #expect("UNINTENDED_PURCHASE" == AdvancedCommerceRefundReason.unintendedPurchase.rawValue)
        #expect("FULFILLMENT_ISSUE" == AdvancedCommerceRefundReason.fulfillmentIssue.rawValue)
        #expect("UNSATISFIED_WITH_PURCHASE" == AdvancedCommerceRefundReason.unsatisfiedWithPurchase.rawValue)
        #expect("LEGAL" == AdvancedCommerceRefundReason.legal.rawValue)
        #expect("OTHER" == AdvancedCommerceRefundReason.other.rawValue)
        #expect("MODIFY_ITEMS_REFUND" == AdvancedCommerceRefundReason.modifyItemsRefund.rawValue)
        #expect("SIMULATE_REFUND_DECLINE" == AdvancedCommerceRefundReason.simulateRefundDecline.rawValue)

        #expect(AdvancedCommerceRefundReason.legal == AdvancedCommerceRefundReason(rawValue: "LEGAL"))
        #expect(AdvancedCommerceRefundReason.other == AdvancedCommerceRefundReason(rawValue: "OTHER"))
        #expect(AdvancedCommerceRefundReason(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundReason.unintendedPurchase)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundReason.fulfillmentIssue)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundReason.unsatisfiedWithPurchase)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundReason.legal)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundReason.other)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundReason.modifyItemsRefund)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundReason.simulateRefundDecline)
    }

    @Test func advancedCommerceRefundType() throws {
        #expect("FULL" == AdvancedCommerceRefundType.full.rawValue)
        #expect("PRORATED" == AdvancedCommerceRefundType.prorated.rawValue)
        #expect("CUSTOM" == AdvancedCommerceRefundType.custom.rawValue)

        #expect(AdvancedCommerceRefundType.full == AdvancedCommerceRefundType(rawValue: "FULL"))
        #expect(AdvancedCommerceRefundType.prorated == AdvancedCommerceRefundType(rawValue: "PRORATED"))
        #expect(AdvancedCommerceRefundType.custom == AdvancedCommerceRefundType(rawValue: "CUSTOM"))
        #expect(AdvancedCommerceRefundType(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundType.full)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundType.prorated)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceRefundType.custom)
    }

    @Test func advancedCommerceOfferPeriod() throws {
        #expect("P3D" == AdvancedCommerceOfferPeriod.p3D.rawValue)
        #expect("P1W" == AdvancedCommerceOfferPeriod.p1W.rawValue)
        #expect("P2W" == AdvancedCommerceOfferPeriod.p2W.rawValue)
        #expect("P1M" == AdvancedCommerceOfferPeriod.p1M.rawValue)
        #expect("P2M" == AdvancedCommerceOfferPeriod.p2M.rawValue)
        #expect("P3M" == AdvancedCommerceOfferPeriod.p3M.rawValue)

        #expect(AdvancedCommerceOfferPeriod.p1W == AdvancedCommerceOfferPeriod(rawValue: "P1W"))
        #expect(AdvancedCommerceOfferPeriod.p1M == AdvancedCommerceOfferPeriod(rawValue: "P1M"))
        #expect(AdvancedCommerceOfferPeriod.p3D == AdvancedCommerceOfferPeriod(rawValue: "P3D"))
        #expect(AdvancedCommerceOfferPeriod(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p3D)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p1W)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p2W)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p1M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p2M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p3M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p6M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p9M)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferPeriod.p1Y)
    }

    @Test func advancedCommerceOfferReason() throws {
        #expect("ACQUISITION" == AdvancedCommerceOfferReason.acquisition.rawValue)
        #expect("WIN_BACK" == AdvancedCommerceOfferReason.winBack.rawValue)
        #expect("RETENTION" == AdvancedCommerceOfferReason.retention.rawValue)

        #expect(AdvancedCommerceOfferReason.acquisition == AdvancedCommerceOfferReason(rawValue: "ACQUISITION"))
        #expect(AdvancedCommerceOfferReason.winBack == AdvancedCommerceOfferReason(rawValue: "WIN_BACK"))
        #expect(AdvancedCommerceOfferReason.retention == AdvancedCommerceOfferReason(rawValue: "RETENTION"))
        #expect(AdvancedCommerceOfferReason(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferReason.acquisition)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferReason.winBack)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceOfferReason.retention)
    }

    @Test func advancedCommerceEffective() throws {
        #expect("IMMEDIATELY" == AdvancedCommerceEffective.immediately.rawValue)
        #expect("NEXT_BILL_CYCLE" == AdvancedCommerceEffective.nextBillCycle.rawValue)

        #expect(AdvancedCommerceEffective.immediately == AdvancedCommerceEffective(rawValue: "IMMEDIATELY"))
        #expect(AdvancedCommerceEffective.nextBillCycle == AdvancedCommerceEffective(rawValue: "NEXT_BILL_CYCLE"))
        #expect(AdvancedCommerceEffective(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceEffective.immediately)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommerceEffective.nextBillCycle)
    }

    @Test func validationUtilsDescription() throws {
        let validDescription = "Valid description"
        #expect(try validDescription == HelperValidationUtils.validateDescription(validDescription))

        let maxLengthDescription = String(repeating: "A", count: 45)
        #expect(try maxLengthDescription == HelperValidationUtils.validateDescription(maxLengthDescription))

        let tooLongDescription = String(repeating: "A", count: 46)
        #expect(throws: (any Error).self) { try HelperValidationUtils.validateDescription(tooLongDescription) }
    }

    @Test func validationUtilsDisplayName() throws {
        let validDisplayName = "Valid Name"
        #expect(try validDisplayName == HelperValidationUtils.validateDisplayName(validDisplayName))

        let maxLengthDisplayName = String(repeating: "A", count: 30)
        #expect(try maxLengthDisplayName == HelperValidationUtils.validateDisplayName(maxLengthDisplayName))

        let tooLongDisplayName = String(repeating: "A", count: 31)
        #expect(throws: (any Error).self) { try HelperValidationUtils.validateDisplayName(tooLongDisplayName) }
    }

    @Test func validationUtilsSku() throws {
        let validSku = "valid.sku.123"
        #expect(try validSku == HelperValidationUtils.validateSku(validSku))

        let maxLengthSku = String(repeating: "A", count: 128)
        #expect(try maxLengthSku == HelperValidationUtils.validateSku(maxLengthSku))

        let tooLongSku = String(repeating: "A", count: 129)
        #expect(throws: (any Error).self) { try HelperValidationUtils.validateSku(tooLongSku) }
    }

    @Test func validationUtilsPeriodCount() throws {
        #expect(try 1 == HelperValidationUtils.validatePeriodCount(1))
        #expect(try 6 == HelperValidationUtils.validatePeriodCount(6))
        #expect(try 12 == HelperValidationUtils.validatePeriodCount(12))

        #expect(throws: (any Error).self) { try HelperValidationUtils.validatePeriodCount(0) }
        #expect(throws: (any Error).self) { try HelperValidationUtils.validatePeriodCount(13) }
    }

    @Test func validationUtilsItems() throws {
        let validList = [try AdvancedCommerceOneTimeChargeItemV1(sku: "sku1", description: "desc", displayName: "name", price: 1000)]
        #expect(try validList == HelperValidationUtils.validateItems(validList))

        let emptyList: [AdvancedCommerceOneTimeChargeItemV1] = []
        #expect(throws: (any Error).self) { try HelperValidationUtils.validateItems(emptyList) }
    }

    @Test func validationUtilsMeasuresLengthInUnicodeCodePoints() throws {
        let nonBmpDescription = String(repeating: "\u{1F44D}", count: 45)
        #expect(try nonBmpDescription == HelperValidationUtils.validateDescription(nonBmpDescription))
        #expect(throws: (any Error).self) { try HelperValidationUtils.validateDescription(nonBmpDescription + "\u{1F44D}") }

        let combiningDisplayName = String(repeating: "e\u{0301}", count: 15)
        #expect(try combiningDisplayName == HelperValidationUtils.validateDisplayName(combiningDisplayName))
        #expect(throws: (any Error).self) { try HelperValidationUtils.validateDisplayName(String(repeating: "e\u{0301}", count: 16)) }

        let combiningSku = String(repeating: "e\u{0301}", count: 64)
        #expect(try combiningSku == HelperValidationUtils.validateSku(combiningSku))
        #expect(throws: (any Error).self) { try HelperValidationUtils.validateSku(combiningSku + "e") }
    }

    @Test func validationErrorsReportFieldName() throws {
        let requestInfo = AdvancedCommerceRequestInfo(requestReferenceId: UUID())
        let tooLongSku = String(repeating: "A", count: 129)

        assertValidationError(try HelperValidationUtils.validateItems([String]()), "items list cannot be empty")
        assertValidationError(try HelperValidationUtils.validateSku(tooLongSku), "SKU length cannot exceed 128 characters")
        // an optional list may be empty (only a required list must be non-empty)
        _ = AdvancedCommerceSubscriptionModifyInAppRequestV1(requestInfo: requestInfo, retainBillingCycle: true, transactionId: "transactionId", addItems: [])
        _ = AdvancedCommerceSubscriptionModifyInAppRequestV1(requestInfo: requestInfo, retainBillingCycle: true, transactionId: "transactionId", changeItems: [])
        _ = AdvancedCommerceSubscriptionModifyInAppRequestV1(requestInfo: requestInfo, retainBillingCycle: true, transactionId: "transactionId", removeItems: [])

        let migrateDescriptors = try AdvancedCommerceSubscriptionMigrateDescriptors(description: "description", displayName: "displayName")
        let migrateItem = try AdvancedCommerceSubscriptionMigrateItemV1(sku: "sku", description: "description", displayName: "displayName")
        assertValidationError(try AdvancedCommerceSubscriptionMigrateRequestV1(requestInfo: requestInfo, descriptors: migrateDescriptors, items: [], targetProductId: "targetProductId", taxCode: "taxCode"), "items list cannot be empty")
        #expect(throws: Never.self) { try AdvancedCommerceSubscriptionMigrateRequestV1(requestInfo: requestInfo, descriptors: migrateDescriptors, items: [migrateItem], targetProductId: "targetProductId", taxCode: "taxCode", renewalItems: []) }

        assertValidationError(try AdvancedCommerceSubscriptionModifyChangeItemV1(sku: "sku", description: "description", displayName: "displayName", currentSku: tooLongSku, effective: .immediately, reason: .upgrade, price: 1000), "currentSKU length cannot exceed 128 characters")
        assertValidationError(try AdvancedCommerceSubscriptionModifyChangeItemV1(sku: tooLongSku, description: "description", displayName: "displayName", currentSku: "currentSku", effective: .immediately, reason: .upgrade, price: 1000), "SKU length cannot exceed 128 characters")
        assertValidationError(try AdvancedCommerceSubscriptionChangeMetadataItemV1(currentSku: tooLongSku, effective: .immediately), "currentSKU length cannot exceed 128 characters")
        assertValidationError(try AdvancedCommerceSubscriptionPriceChangeItemV1(sku: "sku", dependentSKUs: [tooLongSku], price: 1000), "dependentSKUs length cannot exceed 128 characters")
    }

    @Test func encodingSubscriptionCreateRequestValidatesFieldsChangedAfterInitialization() throws {
        let offer = try AdvancedCommerceOfferV1(period: .p1M, periodCount: 3, price: 1000, reason: .acquisition)
        let item = try AdvancedCommerceSubscriptionCreateItemV1(sku: "sku", description: "description", displayName: "displayName", offer: offer, price: 2000)
        let descriptors = try AdvancedCommerceDescriptors(description: "description", displayName: "displayName")
        let validRequest = try AdvancedCommerceSubscriptionCreateRequestV1(requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID()), currency: "USD", descriptors: descriptors, items: [item], period: .p1M, taxCode: "taxCode")
        #expect(throws: Never.self) { try getJsonEncoder().encode(validRequest) }

        var request = validRequest
        request.descriptors.description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(request), "description length cannot exceed 45 characters")

        request = validRequest
        request.descriptors.displayName = String(repeating: "A", count: 31)
        assertValidationError(try getJsonEncoder().encode(request), "displayName length cannot exceed 30 characters")

        request = validRequest
        request.items = []
        assertValidationError(try getJsonEncoder().encode(request), "items list cannot be empty")

        request = validRequest
        request.items[0].description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(request), "description length cannot exceed 45 characters")

        request = validRequest
        request.items[0].sku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(request), "SKU length cannot exceed 128 characters")

        request = validRequest
        request.items[0].offer!.periodCount = 13
        assertValidationError(try getJsonEncoder().encode(request), "periodCount must be between 1 and 12")
    }

    @Test func encodingSubscriptionModifyInAppRequestValidatesFieldsChangedAfterInitialization() throws {
        let offer = try AdvancedCommerceOfferV1(period: .p1M, periodCount: 3, price: 1000, reason: .retention)
        let addItem = try AdvancedCommerceSubscriptionModifyAddItem(sku: "sku", description: "description", displayName: "displayName", price: 2000, offer: offer)
        let changeItem = try AdvancedCommerceSubscriptionModifyChangeItemV1(sku: "sku2", description: "description", displayName: "displayName", currentSku: "currentSku", effective: .immediately, reason: .applyOffer, offer: offer, price: 3000)
        let removeItem = try AdvancedCommerceSubscriptionModifyRemoveItem(sku: "sku3")
        let descriptors = try AdvancedCommerceSubscriptionModifyDescriptors(effective: .nextBillCycle, description: "description", displayName: "displayName")
        let validRequest = AdvancedCommerceSubscriptionModifyInAppRequestV1(requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID()), retainBillingCycle: true, transactionId: "transactionId", addItems: [addItem], changeItems: [changeItem], descriptors: descriptors, removeItems: [removeItem])
        #expect(throws: Never.self) { try getJsonEncoder().encode(validRequest) }

        var request = validRequest
        request.addItems = []
        #expect(throws: Never.self) { try getJsonEncoder().encode(request) }

        request = validRequest
        request.changeItems = []
        #expect(throws: Never.self) { try getJsonEncoder().encode(request) }

        request = validRequest
        request.removeItems = []
        #expect(throws: Never.self) { try getJsonEncoder().encode(request) }

        request = validRequest
        request.addItems![0].displayName = String(repeating: "A", count: 31)
        assertValidationError(try getJsonEncoder().encode(request), "displayName length cannot exceed 30 characters")

        request = validRequest
        request.addItems![0].offer!.periodCount = 0
        assertValidationError(try getJsonEncoder().encode(request), "periodCount must be between 1 and 12")

        request = validRequest
        request.changeItems![0].currentSku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(request), "currentSKU length cannot exceed 128 characters")

        request = validRequest
        request.changeItems![0].description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(request), "description length cannot exceed 45 characters")

        request = validRequest
        request.changeItems![0].offer!.periodCount = 13
        assertValidationError(try getJsonEncoder().encode(request), "periodCount must be between 1 and 12")

        request = validRequest
        request.removeItems![0].sku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(request), "SKU length cannot exceed 128 characters")

        request = validRequest
        request.descriptors!.description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(request), "description length cannot exceed 45 characters")
    }

    @Test func encodingSubscriptionMigrateRequestValidatesFieldsChangedAfterInitialization() throws {
        let descriptors = try AdvancedCommerceSubscriptionMigrateDescriptors(description: "description", displayName: "displayName")
        let item = try AdvancedCommerceSubscriptionMigrateItemV1(sku: "sku", description: "description", displayName: "displayName")
        let renewalItem = try AdvancedCommerceSubscriptionMigrateRenewalItem(sku: "sku2", description: "description", displayName: "displayName")
        let validRequest = try AdvancedCommerceSubscriptionMigrateRequestV1(requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID()), descriptors: descriptors, items: [item], targetProductId: "targetProductId", taxCode: "taxCode", renewalItems: [renewalItem])
        #expect(throws: Never.self) { try getJsonEncoder().encode(validRequest) }

        var request = validRequest
        request.items = []
        assertValidationError(try getJsonEncoder().encode(request), "items list cannot be empty")

        request = validRequest
        request.renewalItems = []
        #expect(throws: Never.self) { try getJsonEncoder().encode(request) }

        request = validRequest
        request.items[0].sku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(request), "SKU length cannot exceed 128 characters")

        request = validRequest
        request.renewalItems![0].displayName = String(repeating: "A", count: 31)
        assertValidationError(try getJsonEncoder().encode(request), "displayName length cannot exceed 30 characters")

        request = validRequest
        request.descriptors.description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(request), "description length cannot exceed 45 characters")
    }

    @Test func subscriptionMigrateDescriptorsRequiresDescriptionAndDisplayName() throws {
        let validDescriptors = try AdvancedCommerceSubscriptionMigrateDescriptors(description: "description", displayName: "displayName")
        let node = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(validDescriptors)) as! [String: Any]
        #expect("description" == node["description"] as? String)
        #expect("displayName" == node["displayName"] as? String)

        TestingUtility.confirmRequiredKeys(AdvancedCommerceSubscriptionMigrateDescriptors.self, node, requiredKeys: ["description", "displayName"])
    }

    @Test func encodingOtherRequestsValidatesFieldsChangedAfterInitialization() throws {
        let requestInfo = AdvancedCommerceRequestInfo(requestReferenceId: UUID())

        var oneTimeChargeItem = try AdvancedCommerceOneTimeChargeItemV1(sku: "sku", description: "description", displayName: "displayName", price: 1000)
        oneTimeChargeItem.description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(AdvancedCommerceOneTimeChargeCreateRequestV1(requestInfo: requestInfo, currency: "USD", item: oneTimeChargeItem, taxCode: "taxCode")), "description length cannot exceed 45 characters")

        let refundItem = try AdvancedCommerceRequestRefundItem(sku: "sku", refundReason: .legal, refundType: .full, revoke: true)
        var refundRequest = try AdvancedCommerceRequestRefundRequestV1(requestInfo: requestInfo, items: [refundItem], refundRiskingPreference: true)
        #expect(throws: Never.self) { try getJsonEncoder().encode(refundRequest) }
        refundRequest.items[0].sku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(refundRequest), "SKU length cannot exceed 128 characters")
        refundRequest.items = []
        assertValidationError(try getJsonEncoder().encode(refundRequest), "items list cannot be empty")

        let priceChangeItem = try AdvancedCommerceSubscriptionPriceChangeItemV1(sku: "sku", dependentSKUs: ["dependentSKU"], price: 1000)
        var priceChangeRequest = try AdvancedCommerceSubscriptionPriceChangeRequestV1(requestInfo: requestInfo, items: [priceChangeItem])
        #expect(throws: Never.self) { try getJsonEncoder().encode(priceChangeRequest) }
        priceChangeRequest.items[0].dependentSKUs = [String(repeating: "A", count: 129)]
        assertValidationError(try getJsonEncoder().encode(priceChangeRequest), "dependentSKUs length cannot exceed 128 characters")
        priceChangeRequest.items[0].dependentSKUs = nil
        priceChangeRequest.items[0].sku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(priceChangeRequest), "SKU length cannot exceed 128 characters")
        priceChangeRequest.items = []
        assertValidationError(try getJsonEncoder().encode(priceChangeRequest), "items list cannot be empty")

        var reactivateItem = try AdvancedCommerceSubscriptionReactivateItem(sku: "sku")
        reactivateItem.sku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(AdvancedCommerceSubscriptionReactivateInAppRequestV1(requestInfo: requestInfo, transactionId: "transactionId", items: [reactivateItem])), "SKU length cannot exceed 128 characters")

        let changeMetadataItem = try AdvancedCommerceSubscriptionChangeMetadataItemV1(currentSku: "currentSku", effective: .immediately, sku: "sku", description: "description", displayName: "displayName")
        let changeMetadataDescriptors = try AdvancedCommerceSubscriptionChangeMetadataDescriptors(effective: .immediately, description: "description", displayName: "displayName")
        let validChangeMetadataRequest = AdvancedCommerceSubscriptionChangeMetadataRequestV1(requestInfo: requestInfo, descriptors: changeMetadataDescriptors, items: [changeMetadataItem])
        #expect(throws: Never.self) { try getJsonEncoder().encode(validChangeMetadataRequest) }
        var changeMetadataRequest = validChangeMetadataRequest
        changeMetadataRequest.items![0].sku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(changeMetadataRequest), "SKU length cannot exceed 128 characters")
        changeMetadataRequest = validChangeMetadataRequest
        changeMetadataRequest.items![0].currentSku = String(repeating: "A", count: 129)
        assertValidationError(try getJsonEncoder().encode(changeMetadataRequest), "currentSKU length cannot exceed 128 characters")
        changeMetadataRequest = validChangeMetadataRequest
        changeMetadataRequest.items![0].description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(changeMetadataRequest), "description length cannot exceed 45 characters")
        changeMetadataRequest = validChangeMetadataRequest
        changeMetadataRequest.descriptors!.displayName = String(repeating: "A", count: 31)
        assertValidationError(try getJsonEncoder().encode(changeMetadataRequest), "displayName length cannot exceed 30 characters")
    }

    @Test func subscriptionChangeMetadataRequestAcceptsAnEmptyOrOmittedItemsList() throws {
        let requestInfo = AdvancedCommerceRequestInfo(requestReferenceId: UUID())

        let emptyItemsRequest = AdvancedCommerceSubscriptionChangeMetadataRequestV1(requestInfo: requestInfo, items: [])
        let emptyNode = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(emptyItemsRequest)) as! [String: Any]
        #expect(0 == (emptyNode["items"] as? [Any])?.count)

        let noItemsRequest = AdvancedCommerceSubscriptionChangeMetadataRequestV1(requestInfo: requestInfo, storefront: "USA")
        let node = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(noItemsRequest)) as! [String: Any]
        #expect(node["items"] == nil)
        #expect("USA" == node["storefront"] as? String)
    }

    @Test func subscriptionReactivateInAppRequestItemsValidation() throws {
        let requestInfo = AdvancedCommerceRequestInfo(requestReferenceId: UUID())
        let item = try AdvancedCommerceSubscriptionReactivateItem(sku: "sku")

        // an optional list may be empty (only a required list must be non-empty)
        _ = AdvancedCommerceSubscriptionReactivateInAppRequestV1(requestInfo: requestInfo, transactionId: "transactionId", items: [])
        var emptyItemsRequest = AdvancedCommerceSubscriptionReactivateInAppRequestV1(requestInfo: requestInfo, transactionId: "transactionId", items: [item])
        emptyItemsRequest.items = []
        #expect(throws: Never.self) { try getJsonEncoder().encode(emptyItemsRequest) }

        let noItemsRequest = AdvancedCommerceSubscriptionReactivateInAppRequestV1(requestInfo: requestInfo, transactionId: "transactionId")
        #expect(noItemsRequest.items == nil)
        let noItemsNode = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(noItemsRequest)) as! [String: Any]
        #expect(noItemsNode["items"] == nil)

        let validRequest = AdvancedCommerceSubscriptionReactivateInAppRequestV1(requestInfo: requestInfo, transactionId: "transactionId", items: [item])
        #expect([item] == validRequest.items)
        let validNode = try JSONSerialization.jsonObject(with: getJsonEncoder().encode(validRequest)) as! [String: Any]
        #expect("sku" == ((validNode["items"] as! [[String: Any]])[0])["SKU"] as? String)
    }

    @Test func decodingPayloadsAppliesRequestLimits() throws {
        let json = "{\"SKU\": \"sku\", \"description\": \"description\", \"displayName\": \"displayName\", \"offer\": {\"period\": \"P1M\", \"periodCount\": %d, \"price\": 1000, \"reason\": \"ACQUISITION\"}, \"price\": 2000}"

        assertValidationError(try getJsonDecoder().decode(AdvancedCommerceTransactionItem.self, from: String(format: json, 13).data(using: .utf8)!), "periodCount must be between 1 and 12")

        let item = try getJsonDecoder().decode(AdvancedCommerceTransactionItem.self, from: String(format: json, 12).data(using: .utf8)!)
        #expect(12 == item.offer!.periodCount)
        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    private func assertValidationError<T>(_ expression: @autoclosure () throws -> T, _ expectedDescription: String, sourceLocation: SourceLocation = #_sourceLocation) {
        guard let error = #expect(throws: HelperValidationUtils.ValidationError.self, sourceLocation: sourceLocation, performing: { try expression() }) else {
            return
        }
        #expect(expectedDescription == error.description, sourceLocation: sourceLocation)
    }

    @Test func advancedCommerceDescriptors() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceDescriptors.json")
        let jsonDecoder = getJsonDecoder()

        let descriptors = try jsonDecoder.decode(AdvancedCommerceDescriptors.self, from: json.data(using: .utf8)!)

        #expect("description" == descriptors.description)
        #expect("display name" == descriptors.displayName)

        TestingUtility.confirmCodableInternallyConsistent(descriptors)
    }

    @Test func advancedCommerceOneTimeChargeItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceOneTimeChargeItemV1.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceOneTimeChargeItemV1.self, from: json.data(using: .utf8)!)

        #expect("description" == item.description)
        #expect("display name" == item.displayName)
        #expect("sku" == item.sku)
        #expect(15000 == item.price)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionCreateItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionCreateItemV1.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionCreateItemV1.self, from: json.data(using: .utf8)!)

        #expect("description" == item.description)
        #expect("display name" == item.displayName)
        #expect("sku" == item.sku)
        #expect(20000 == item.price)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceRequestRefundItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceRequestRefundItem.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceRequestRefundItem.self, from: json.data(using: .utf8)!)

        #expect("sku" == item.sku)
        #expect(AdvancedCommerceRefundReason.legal == item.refundReason)
        #expect(AdvancedCommerceRefundType.full == item.refundType)
        #expect(true == item.revoke)
        #expect(5000 == item.refundAmount)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceRequestRefundItemRefundAmountIs64Bit() throws {
        let refundAmount: Int64 = 5_000_000_000
        let item = try AdvancedCommerceRequestRefundItem(sku: "sku", refundReason: .legal, refundType: .custom, revoke: false, refundAmount: refundAmount)
        #expect(try refundAmount == encodeToDictionary(item)["refundAmount"] as? Int64)

        var json = TestingUtility.readJsonObject("resources/models/advancedCommerceRequestRefundItem.json")
        json["refundAmount"] = refundAmount
        let decoded = try getJsonDecoder().decode(AdvancedCommerceRequestRefundItem.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(refundAmount == decoded.refundAmount)
        TestingUtility.confirmCodableInternallyConsistent(decoded)
    }

    @Test func advancedCommerceOffer() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceOfferV1.json")
        let jsonDecoder = getJsonDecoder()

        let offer = try jsonDecoder.decode(AdvancedCommerceOfferV1.self, from: json.data(using: .utf8)!)

        #expect(AdvancedCommerceOfferPeriod.p1W == offer.period)
        #expect(3 == offer.periodCount)
        #expect(5000 == offer.price)
        #expect(AdvancedCommerceOfferReason.winBack == offer.reason)

        TestingUtility.confirmCodableInternallyConsistent(offer)
    }

    @Test func advancedCommerceOneTimeChargeCreateRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceOneTimeChargeCreateRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceOneTimeChargeCreateRequestV1.self, from: json.data(using: .utf8)!)

        #expect("USD" == request.currency)
        #expect("taxCode" == request.taxCode)
        #expect("USA" == request.storefront)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionCreateRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionCreateRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionCreateRequestV1.self, from: json.data(using: .utf8)!)

        #expect("USD" == request.currency)
        #expect(2 == request.items.count)
        #expect(AdvancedCommercePeriod.p1M == request.period)
        #expect("taxCode" == request.taxCode)
        #expect("USA" == request.storefront)
        #expect("transactionId" == request.previousTransactionId)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceRequestRefundRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceRequestRefundRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceRequestRefundRequestV1.self, from: json.data(using: .utf8)!)

        #expect(2 == request.items.count)
        #expect(request.refundRiskingPreference)
        #expect("USD" == request.currency)
        #expect("USA" == request.storefront)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionCancelRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionCancelRequest.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionCancelRequest.self, from: json.data(using: .utf8)!)

        #expect("USA" == request.storefront)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionRevokeRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionRevokeRequest.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionRevokeRequest.self, from: json.data(using: .utf8)!)

        #expect(request.refundRiskingPreference)
        #expect(AdvancedCommerceRefundReason.legal == request.refundReason)
        #expect("FULL" == request.rawRefundType)
        #expect("USA" == request.storefront)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionPriceChangeRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionPriceChangeRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionPriceChangeRequestV1.self, from: json.data(using: .utf8)!)

        #expect("USD" == request.currency)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceRequestRefundResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceRequestRefundResponse.json")
        let jsonDecoder = getJsonDecoder()

        let response = try jsonDecoder.decode(AdvancedCommerceRequestRefundResponse.self, from: json.data(using: .utf8)!)

        #expect(response.signedRenewalInfo == nil)
        #expect("signed_transaction_info_value" == response.signedTransactionInfo)

        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func advancedCommerceSubscriptionCancelResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionCancelResponse.json")
        let jsonDecoder = getJsonDecoder()

        let response = try jsonDecoder.decode(AdvancedCommerceSubscriptionCancelResponse.self, from: json.data(using: .utf8)!)

        #expect("signed_renewal_info" == response.signedRenewalInfo)
        #expect("signed_transaction_info" == response.signedTransactionInfo)
        #expect([AdvancedCommerceBundleTransaction(signedRenewalInfo: "signed_renewal_info_1", signedTransactionInfo: "signed_transaction_info_1")] == response.transactions)

        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func advancedCommerceTransactionsResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceTransactionsResponse.json")

        let response = try getJsonDecoder().decode(AdvancedCommerceTransactionsResponse.self, from: json.data(using: .utf8)!)

        #expect("signed_transaction_info" == response.signedTransactionInfo)
        #expect("signed_renewal_info" == response.signedRenewalInfo)
        #expect([
            AdvancedCommerceTransaction(signedTransactionInfo: "signed_transaction_info_1", signedRenewalInfo: "signed_renewal_info_1"),
            AdvancedCommerceTransaction(signedTransactionInfo: "signed_transaction_info_2"),
        ] == response.transactions)

        TestingUtility.confirmCodableInternallyConsistent(response)
        TestingUtility.confirmRequiredKeys(AdvancedCommerceTransactionsResponse.self, TestingUtility.readJsonObject("resources/models/advancedCommerceTransactionsResponse.json"), requiredKeys: ["transactions"])
    }

    @Test func advancedCommerceBundleItemsDetailsResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceBundleItemsDetailsResponse.json")

        let response = try getJsonDecoder().decode(AdvancedCommerceBundleItemsDetailsResponse.self, from: json.data(using: .utf8)!)

        #expect(1 == response.items.count)
        let item = response.items[0]
        #expect("BUNDLE_1M" == item.sku)
        #expect(item.isUnbundleable)
        #expect([
            try AdvancedCommerceBundleItemsDetailsBundleItem(sku: "NEWS_1M", description: "Daily news.", displayName: "News", price: 4990, taxCode: "C003-00-1", appAppleId: 1234567890, appleProductId: "com.example.news"),
            try AdvancedCommerceBundleItemsDetailsBundleItem(sku: "SPORTS_1M", description: "Live sports.", displayName: "Sports", price: 5990, taxCode: "C003-00-2"),
        ] == item.bundleItems)

        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func advancedCommerceV2RequestLimits() throws {
        let requestInfo = AdvancedCommerceRequestInfo(requestReferenceId: UUID())
        let tier = try AdvancedCommerceSeatPriceTier(price: 1000, maximumSeatQuantity: 5)
        #expect(throws: (any Error).self) { try AdvancedCommerceSeatPriceTier(price: 1000, maximumSeatQuantity: 0) }
        #expect(throws: AdvancedCommerceSubscriptionPriceChangeItem.ValidationError.tooFewSeatPriceTiers) { try AdvancedCommerceSubscriptionPriceChangeItem(sku: "sku", price: 1000, seatPriceTiers: []) }
        #expect(throws: AdvancedCommerceSubscriptionPriceChangeItem.ValidationError.tooManySeatPriceTiers) { try AdvancedCommerceSubscriptionPriceChangeItem(sku: "sku", price: 1000, seatPriceTiers: Array(repeating: tier, count: 6)) }
        var priceChangeItem = try AdvancedCommerceSubscriptionPriceChangeItem(sku: "sku", price: 1000, seatPriceTiers: Array(repeating: tier, count: 5))
        #expect(throws: Never.self) { try getJsonEncoder().encode(priceChangeItem) }
        priceChangeItem.seatPriceTiers = Array(repeating: tier, count: 6)
        #expect(throws: (any Error).self) { try getJsonEncoder().encode(priceChangeItem) }

        let bundleItem = try AdvancedCommerceMigrateBundleItem(sku: "sku", description: "description", displayName: "displayName", price: 1000)
        // the published pages give bundleItems no item count: any number of items
        #expect(throws: Never.self) { try AdvancedCommerceSubscriptionMigrateItem(sku: "sku", description: "description", displayName: "displayName", bundleItems: [bundleItem]) }
        #expect(throws: Never.self) { try AdvancedCommerceSubscriptionMigrateItem(sku: "sku", description: "description", displayName: "displayName", bundleItems: Array(repeating: bundleItem, count: 16)) }

        #expect(throws: AdvancedCommerceSubscriptionRevokeRequest.ValidationError.revokeSeatQuantityOutOfRange) { try AdvancedCommerceSubscriptionRevokeRequest(requestInfo: requestInfo, refundReason: .legal, refundRiskingPreference: true, refundType: .full, revokeSeatQuantity: 0) }
        #expect(throws: Never.self) { try AdvancedCommerceSubscriptionRevokeRequest(requestInfo: requestInfo, refundReason: .legal, refundRiskingPreference: true, refundType: .full, revokeSeatQuantity: 1) }
    }

    @Test func responsesWithoutRequiredFieldsFailToDecode() throws {
        TestingUtility.confirmRequiredKeys(AdvancedCommerceRequestRefundResponse.self, TestingUtility.readJsonObject("resources/models/advancedCommerceRequestRefundResponse.json"), requiredKeys: ["signedTransactionInfo"])
        TestingUtility.confirmRequiredKeys(AdvancedCommerceSubscriptionCancelResponse.self, TestingUtility.readJsonObject("resources/models/advancedCommerceSubscriptionCancelResponse.json"), requiredKeys: ["signedTransactionInfo", "signedRenewalInfo"])
        TestingUtility.confirmRequiredKeys(AdvancedCommerceSubscriptionChangeMetadataResponse.self, TestingUtility.readJsonObject("resources/models/advancedCommerceSubscriptionChangeMetadataResponse.json"), requiredKeys: ["signedTransactionInfo", "signedRenewalInfo"])
        TestingUtility.confirmRequiredKeys(AdvancedCommerceSubscriptionMigrateResponse.self, TestingUtility.readJsonObject("resources/models/advancedCommerceSubscriptionMigrateResponse.json"), requiredKeys: ["signedTransactionInfo", "signedRenewalInfo"])
        TestingUtility.confirmRequiredKeys(AdvancedCommerceSubscriptionPriceChangeResponse.self, TestingUtility.readJsonObject("resources/models/advancedCommerceSubscriptionPriceChangeResponse.json"), requiredKeys: ["signedTransactionInfo", "signedRenewalInfo"])
        TestingUtility.confirmRequiredKeys(AdvancedCommerceSubscriptionRevokeResponse.self, TestingUtility.readJsonObject("resources/models/advancedCommerceSubscriptionRevokeResponse.json"), requiredKeys: ["signedTransactionInfo", "signedRenewalInfo"])
    }

    @Test func offerAndDescriptorsWithoutARequiredFieldFailToDecode() throws {
        TestingUtility.confirmRequiredKeys(AdvancedCommerceOfferV1.self, TestingUtility.readJsonObject("resources/models/advancedCommerceOfferV1.json"), requiredKeys: ["price", "period", "periodCount", "reason"])
        TestingUtility.confirmRequiredKeys(AdvancedCommerceDescriptors.self, TestingUtility.readJsonObject("resources/models/advancedCommerceDescriptors.json"), requiredKeys: ["displayName", "description"])
    }

    @Test func offerAndDescriptorsOutsideTheRequestLimitsFailToDecode() throws {
        func offerJson(_ periodCount: Int) -> Data {
            return "{\"price\": 1000, \"period\": \"P1M\", \"periodCount\": \(periodCount), \"reason\": \"ACQUISITION\"}".data(using: .utf8)!
        }
        func descriptorsJson(displayName: Int, description: Int) -> Data {
            return "{\"displayName\": \"\(String(repeating: "A", count: displayName))\", \"description\": \"\(String(repeating: "A", count: description))\"}".data(using: .utf8)!
        }
        assertValidationError(try getJsonDecoder().decode(AdvancedCommerceOffer.self, from: offerJson(13)), "periodCount must be between 1 and 12")
        assertValidationError(try getJsonDecoder().decode(AdvancedCommerceOffer.self, from: offerJson(0)), "periodCount must be between 1 and 12")
        assertValidationError(try getJsonDecoder().decode(AdvancedCommerceDescriptors.self, from: descriptorsJson(displayName: 31, description: 45)), "displayName length cannot exceed 30 characters")
        assertValidationError(try getJsonDecoder().decode(AdvancedCommerceDescriptors.self, from: descriptorsJson(displayName: 30, description: 46)), "description length cannot exceed 45 characters")

        for periodCount in [1, 12] {
            let offer = try getJsonDecoder().decode(AdvancedCommerceOffer.self, from: offerJson(periodCount))
            #expect(Int32(periodCount) == offer.periodCount)
            TestingUtility.confirmCodableInternallyConsistent(offer)
        }
        var offer = try getJsonDecoder().decode(AdvancedCommerceOffer.self, from: offerJson(12))
        let descriptors = try getJsonDecoder().decode(AdvancedCommerceDescriptors.self, from: descriptorsJson(displayName: 30, description: 45))
        #expect(30 == descriptors.displayName.count)
        #expect(45 == descriptors.description.count)
        TestingUtility.confirmCodableInternallyConsistent(descriptors)

        offer.periodCount = 13
        assertValidationError(try getJsonEncoder().encode(offer), "periodCount must be between 1 and 12")
        var tooLong = descriptors
        tooLong.displayName = String(repeating: "A", count: 31)
        assertValidationError(try getJsonEncoder().encode(tooLong), "displayName length cannot exceed 30 characters")

        var offerV1 = try AdvancedCommerceOfferV1(period: .p1M, periodCount: 12, price: 1000, reason: .acquisition)
        offerV1.periodCount = 13
        let addItem = try AdvancedCommerceSubscriptionModifyAddItem(sku: "sku", description: "description", displayName: "displayName", price: 2000, offer: offerV1)
        let modifyRequest = AdvancedCommerceSubscriptionModifyInAppRequestV1(requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID()), retainBillingCycle: true, transactionId: "transactionId", addItems: [addItem])
        assertValidationError(try getJsonEncoder().encode(modifyRequest), "periodCount must be between 1 and 12")
        let item = try AdvancedCommerceSubscriptionCreateItemV1(sku: "sku", description: "description", displayName: "displayName", price: 2000)
        let createRequest = try AdvancedCommerceSubscriptionCreateRequestV1(requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID()), currency: "USD", descriptors: tooLong, items: [item], period: .p1M, taxCode: "taxCode")
        assertValidationError(try getJsonEncoder().encode(createRequest), "displayName length cannot exceed 30 characters")
    }

    @Test func offerAndDescriptorsFieldsAreRequiredToBuildARequest() throws {
        let offer = try AdvancedCommerceOfferV1(period: .p1M, periodCount: 3, price: 1000, reason: .acquisition)
        #expect(try ["period", "periodCount", "price", "reason"] == encodeToDictionary(offer).keys.sorted())
        let rawOffer = try AdvancedCommerceOfferV1(rawPeriod: "P1M", periodCount: 3, price: 1000, rawReason: "ACQUISITION")
        #expect(offer == rawOffer)
        let descriptors = try AdvancedCommerceDescriptors(description: "description", displayName: "displayName")
        #expect(try ["description", "displayName"] == encodeToDictionary(descriptors).keys.sorted())

        assertValidationError(try AdvancedCommerceOfferV1(period: .p1M, periodCount: 13, price: 1000, reason: .acquisition), "periodCount must be between 1 and 12")
        assertValidationError(try AdvancedCommerceDescriptors(description: "description", displayName: String(repeating: "A", count: 31)), "displayName length cannot exceed 30 characters")
        assertValidationError(try AdvancedCommerceDescriptors(description: String(repeating: "A", count: 46), displayName: "displayName"), "description length cannot exceed 45 characters")

        let item = try AdvancedCommerceSubscriptionCreateItemV1(sku: "sku", description: "description", displayName: "displayName", offer: offer, price: 2000)
        let validRequest = try AdvancedCommerceSubscriptionCreateRequestV1(requestInfo: AdvancedCommerceRequestInfo(requestReferenceId: UUID()), currency: "USD", descriptors: descriptors, items: [item], period: .p1M, taxCode: "taxCode")
        #expect(throws: Never.self) { try getJsonEncoder().encode(validRequest) }

        var request = validRequest
        request.descriptors.description = String(repeating: "A", count: 46)
        assertValidationError(try getJsonEncoder().encode(request), "description length cannot exceed 45 characters")
    }

    private func encodeToDictionary(_ value: any Encodable) throws -> [String: Any] {
        return try JSONSerialization.jsonObject(with: getJsonEncoder().encode(value)) as! [String: Any]
    }

    @Test func advancedCommerceSubscriptionRevokeResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionRevokeResponse.json")
        let jsonDecoder = getJsonDecoder()

        let response = try jsonDecoder.decode(AdvancedCommerceSubscriptionRevokeResponse.self, from: json.data(using: .utf8)!)

        #expect("signed_renewal_info" == response.signedRenewalInfo)
        #expect("signed_transaction_info" == response.signedTransactionInfo)
        #expect([AdvancedCommerceBundleTransaction(signedRenewalInfo: "signed_renewal_info_1", signedTransactionInfo: "signed_transaction_info_1")] == response.transactions)

        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func advancedCommerceSubscriptionPriceChangeResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionPriceChangeResponse.json")
        let jsonDecoder = getJsonDecoder()

        let response = try jsonDecoder.decode(AdvancedCommerceSubscriptionPriceChangeResponse.self, from: json.data(using: .utf8)!)

        #expect("signed_renewal_info" == response.signedRenewalInfo)
        #expect("signed_transaction_info" == response.signedTransactionInfo)

        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func advancedCommerceSubscriptionChangeMetadataResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionChangeMetadataResponse.json")
        let jsonDecoder = getJsonDecoder()

        let response = try jsonDecoder.decode(AdvancedCommerceSubscriptionChangeMetadataResponse.self, from: json.data(using: .utf8)!)

        #expect("signed_renewal_info" == response.signedRenewalInfo)
        #expect("signed_transaction_info" == response.signedTransactionInfo)

        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func advancedCommerceSubscriptionMigrateRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionMigrateRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionMigrateRequestV1.self, from: json.data(using: .utf8)!)

        #expect("taxCode" == request.taxCode)
        #expect("targetProductId" == request.targetProductId)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionModifyInAppRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionModifyInAppRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionModifyInAppRequestV1.self, from: json.data(using: .utf8)!)

        #expect("USD" == request.currency)
        #expect(request.descriptors != nil)
        #expect("taxCode" == request.taxCode)
        #expect("transactionId" == request.transactionId)
        #expect(request.retainBillingCycle)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionReactivateInAppRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionReactivateInAppRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionReactivateInAppRequestV1.self, from: json.data(using: .utf8)!)

        #expect(request.items != nil)
        #expect("transactionId" == request.transactionId)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionChangeMetadataRequest() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionChangeMetadataRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionChangeMetadataRequestV1.self, from: json.data(using: .utf8)!)

        #expect(request.items != nil)

        TestingUtility.confirmCodableInternallyConsistent(request)
    }

    @Test func advancedCommerceSubscriptionMigrateDescriptors() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionMigrateDescriptors.json")
        let jsonDecoder = getJsonDecoder()

        let descriptors = try jsonDecoder.decode(AdvancedCommerceSubscriptionMigrateDescriptors.self, from: json.data(using: .utf8)!)

        #expect("description" == descriptors.description)
        #expect("displayName" == descriptors.displayName)

        TestingUtility.confirmCodableInternallyConsistent(descriptors)
    }

    @Test func advancedCommerceSubscriptionModifyDescriptors() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionModifyDescriptors.json")
        let jsonDecoder = getJsonDecoder()

        let descriptors = try jsonDecoder.decode(AdvancedCommerceSubscriptionModifyDescriptors.self, from: json.data(using: .utf8)!)

        #expect("description" == descriptors.description)
        #expect("displayName" == descriptors.displayName)
        #expect(AdvancedCommerceEffective.immediately == descriptors.effective)

        TestingUtility.confirmCodableInternallyConsistent(descriptors)
    }

    @Test func advancedCommerceSubscriptionChangeMetadataDescriptors() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionChangeMetadataDescriptors.json")
        let jsonDecoder = getJsonDecoder()

        let descriptors = try jsonDecoder.decode(AdvancedCommerceSubscriptionChangeMetadataDescriptors.self, from: json.data(using: .utf8)!)

        #expect("description" == descriptors.description)
        #expect("displayName" == descriptors.displayName)
        #expect(AdvancedCommerceEffective.immediately == descriptors.effective)

        TestingUtility.confirmCodableInternallyConsistent(descriptors)
    }

    @Test func advancedCommerceSubscriptionMigrateItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionMigrateItemV1.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionMigrateItemV1.self, from: json.data(using: .utf8)!)

        #expect("description" == item.description)
        #expect("displayName" == item.displayName)
        #expect("sku" == item.sku)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionMigrateRenewalItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionMigrateRenewalItem.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionMigrateRenewalItem.self, from: json.data(using: .utf8)!)

        #expect("description" == item.description)
        #expect("displayName" == item.displayName)
        #expect("sku" == item.sku)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionModifyAddItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionModifyAddItem.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionModifyAddItem.self, from: json.data(using: .utf8)!)

        #expect("description" == item.description)
        #expect("displayName" == item.displayName)
        #expect("sku" == item.sku)
        #expect(12000 == item.price)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionModifyChangeItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionModifyChangeItemV1.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionModifyChangeItemV1.self, from: json.data(using: .utf8)!)

        #expect("description" == item.description)
        #expect("displayName" == item.displayName)
        #expect("sku" == item.sku)
        #expect("currentSku" == item.currentSku)
        #expect(13000 == item.price)
        #expect(AdvancedCommerceEffective.immediately == item.effective)
        #expect(AdvancedCommerceReason.upgrade == item.reason)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionModifyRemoveItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionModifyRemoveItem.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionModifyRemoveItem.self, from: json.data(using: .utf8)!)

        #expect("sku" == item.sku)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionModifyPeriodChange() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionModifyPeriodChange.json")
        let jsonDecoder = getJsonDecoder()

        let periodChange = try jsonDecoder.decode(AdvancedCommerceSubscriptionModifyPeriodChange.self, from: json.data(using: .utf8)!)

        #expect(AdvancedCommercePeriod.p3M == periodChange.period)
        #expect(AdvancedCommerceEffective.immediately == periodChange.effective)

        TestingUtility.confirmCodableInternallyConsistent(periodChange)
    }

    @Test func advancedCommerceSubscriptionPriceChangeItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionPriceChangeItemV1.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionPriceChangeItemV1.self, from: json.data(using: .utf8)!)

        #expect("sku" == item.sku)
        #expect(16000 == item.price)
        #expect("dependentSKU" == item.dependentSKUs?[0])

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionPriceChangeItemDependentSKUValidation() throws {
        let validSku = String(repeating: "A", count: 128)
        let tooLongSku = String(repeating: "A", count: 129)

        let item = try AdvancedCommerceSubscriptionPriceChangeItemV1(sku: "sku", dependentSKUs: [validSku], price: 1000)
        #expect(validSku == item.dependentSKUs?[0])

        #expect(throws: (any Error).self) { try AdvancedCommerceSubscriptionPriceChangeItemV1(sku: "sku", dependentSKUs: [tooLongSku], price: 1000) }

        let nilListItem = try AdvancedCommerceSubscriptionPriceChangeItemV1(sku: "sku", dependentSKUs: nil, price: 1000)
        #expect(nilListItem.dependentSKUs == nil)
    }

    @Test func advancedCommerceSubscriptionReactivateItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionReactivateItem.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionReactivateItem.self, from: json.data(using: .utf8)!)

        #expect("sku" == item.sku)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceSubscriptionChangeMetadataItem() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionChangeMetadataItemV1.json")
        let jsonDecoder = getJsonDecoder()

        let item = try jsonDecoder.decode(AdvancedCommerceSubscriptionChangeMetadataItemV1.self, from: json.data(using: .utf8)!)

        #expect("description" == item.description)
        #expect("displayName" == item.displayName)
        #expect("sku" == item.sku)
        #expect("currentSku" == item.currentSku)
        #expect(AdvancedCommerceEffective.nextBillCycle == item.effective)

        TestingUtility.confirmCodableInternallyConsistent(item)
    }

    @Test func advancedCommerceRequestInfo() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceRequestInfo.json")
        let jsonDecoder = getJsonDecoder()

        let requestInfo = try jsonDecoder.decode(AdvancedCommerceRequestInfo.self, from: json.data(using: .utf8)!)

        #expect(UUID(uuidString: "550e8400-e29b-41d4-a716-446655440010") == requestInfo.requestReferenceId)
        #expect(UUID(uuidString: "660e8400-e29b-41d4-a716-446655440011") == requestInfo.appAccountToken)
        #expect("consistency_token_value" == requestInfo.consistencyToken)

        TestingUtility.confirmCodableInternallyConsistent(requestInfo)
    }

    @Test func advancedCommerceSubscriptionMigrateResponse() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionMigrateResponse.json")
        let jsonDecoder = getJsonDecoder()

        let response = try jsonDecoder.decode(AdvancedCommerceSubscriptionMigrateResponse.self, from: json.data(using: .utf8)!)

        #expect("signed_renewal_info_value" == response.signedRenewalInfo)
        #expect("signed_transaction_info_value" == response.signedTransactionInfo)

        TestingUtility.confirmCodableInternallyConsistent(response)
    }

    @Test func oneTimeChargeCreateRequestDeserializationSetsOperationAndVersion() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceOneTimeChargeCreateRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceOneTimeChargeCreateRequestV1.self, from: json.data(using: .utf8)!)

        let encoded = try getJsonEncoder().encode(request)
        let node = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("CREATE_ONE_TIME_CHARGE" == node["operation"] as? String)
        #expect("1" == node["version"] as? String)
    }

    @Test func subscriptionCreateRequestDeserializationSetsOperationAndVersion() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionCreateRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionCreateRequestV1.self, from: json.data(using: .utf8)!)

        let encoded = try getJsonEncoder().encode(request)
        let node = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("CREATE_SUBSCRIPTION" == node["operation"] as? String)
        #expect("1" == node["version"] as? String)
    }

    @Test func subscriptionModifyInAppRequestDeserializationSetsOperationAndVersion() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionModifyInAppRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionModifyInAppRequestV1.self, from: json.data(using: .utf8)!)

        let encoded = try getJsonEncoder().encode(request)
        let node = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("MODIFY_SUBSCRIPTION" == node["operation"] as? String)
        #expect("1" == node["version"] as? String)
    }

    @Test func subscriptionReactivateInAppRequestDeserializationSetsOperationAndVersion() throws {
        let json = TestingUtility.readFile("resources/models/advancedCommerceSubscriptionReactivateInAppRequestV1.json")
        let jsonDecoder = getJsonDecoder()

        let request = try jsonDecoder.decode(AdvancedCommerceSubscriptionReactivateInAppRequestV1.self, from: json.data(using: .utf8)!)

        let encoded = try getJsonEncoder().encode(request)
        let node = try JSONSerialization.jsonObject(with: encoded) as! [String: Any]
        #expect("REACTIVATE_SUBSCRIPTION" == node["operation"] as? String)
        #expect("1" == node["version"] as? String)
    }

    @Test func advancedCommercePriceIncreaseInfoStatus() throws {
        #expect("SCHEDULED" == AdvancedCommercePriceIncreaseInfoStatus.scheduled.rawValue)
        #expect("PENDING" == AdvancedCommercePriceIncreaseInfoStatus.pending.rawValue)
        #expect("ACCEPTED" == AdvancedCommercePriceIncreaseInfoStatus.accepted.rawValue)

        #expect(AdvancedCommercePriceIncreaseInfoStatus.scheduled == AdvancedCommercePriceIncreaseInfoStatus(rawValue: "SCHEDULED"))
        #expect(AdvancedCommercePriceIncreaseInfoStatus.pending == AdvancedCommercePriceIncreaseInfoStatus(rawValue: "PENDING"))
        #expect(AdvancedCommercePriceIncreaseInfoStatus.accepted == AdvancedCommercePriceIncreaseInfoStatus(rawValue: "ACCEPTED"))
        #expect(AdvancedCommercePriceIncreaseInfoStatus(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePriceIncreaseInfoStatus.scheduled)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePriceIncreaseInfoStatus.pending)
        TestingUtility.confirmCodableInternallyConsistent(AdvancedCommercePriceIncreaseInfoStatus.accepted)
    }

    @Test func billingPlanType() throws {
        #expect("BILLED_UPFRONT" == BillingPlanType.billedUpfront.rawValue)
        #expect("MONTHLY" == BillingPlanType.monthly.rawValue)

        #expect(BillingPlanType.billedUpfront == BillingPlanType(rawValue: "BILLED_UPFRONT"))
        #expect(BillingPlanType.monthly == BillingPlanType(rawValue: "MONTHLY"))
        #expect(BillingPlanType(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(BillingPlanType.billedUpfront)
        TestingUtility.confirmCodableInternallyConsistent(BillingPlanType.monthly)
    }

    @Test func renewalBillingPlanType() throws {
        #expect("BILLED_UPFRONT" == RenewalBillingPlanType.billedUpfront.rawValue)
        #expect("MONTHLY" == RenewalBillingPlanType.monthly.rawValue)

        #expect(RenewalBillingPlanType.billedUpfront == RenewalBillingPlanType(rawValue: "BILLED_UPFRONT"))
        #expect(RenewalBillingPlanType.monthly == RenewalBillingPlanType(rawValue: "MONTHLY"))
        #expect(RenewalBillingPlanType(rawValue: "INVALID") == nil)

        TestingUtility.confirmCodableInternallyConsistent(RenewalBillingPlanType.billedUpfront)
        TestingUtility.confirmCodableInternallyConsistent(RenewalBillingPlanType.monthly)
    }

    @Test func transactionCommitmentInfoBillingPeriodNumberValidation() throws {
        let info1 = try TransactionCommitmentInfo(billingPeriodNumber: 1)
        #expect(1 == info1.billingPeriodNumber)

        let info12 = try TransactionCommitmentInfo(billingPeriodNumber: 12)
        #expect(12 == info12.billingPeriodNumber)

        let infoNil = try TransactionCommitmentInfo(billingPeriodNumber: nil)
        #expect(infoNil.billingPeriodNumber == nil)

        #expect(throws: (any Error).self) { try TransactionCommitmentInfo(billingPeriodNumber: 0) }
        #expect(throws: (any Error).self) { try TransactionCommitmentInfo(billingPeriodNumber: 13) }
        #expect(throws: (any Error).self) { try TransactionCommitmentInfo(billingPeriodNumber: -1) }
    }
}

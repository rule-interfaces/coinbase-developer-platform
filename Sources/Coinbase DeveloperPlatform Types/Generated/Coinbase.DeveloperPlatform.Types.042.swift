public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventTypes")
        public var eventTypes: [Coinbase.DeveloperPlatform.WebhookSubscriptionResponse.EventTypes]
        @Named("isEnabled")
        public var isEnabled: Bool
        public var secret: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("subscriptionId")
        public var subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var target: Coinbase.DeveloperPlatform.WebhookTarget
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var metadata: Coinbase.DeveloperPlatform.WebhookSubscriptionResponse.Metadata?
        public var labels: [String: String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventTypes: [Coinbase.DeveloperPlatform.WebhookSubscriptionResponse.EventTypes],
            isEnabled: Bool,
            secret: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            target: Coinbase.DeveloperPlatform.WebhookTarget,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            metadata: Coinbase.DeveloperPlatform.WebhookSubscriptionResponse.Metadata? = nil,
            labels: [String: String]? = nil
        ) {
            self.createdAt = createdAt
            self.eventTypes = eventTypes
            self.isEnabled = isEnabled
            self.secret = secret
            self.subscriptionId = subscriptionId
            self.target = target
            self.updatedAt = updatedAt
            self.description = description
            self.metadata = metadata
            self.labels = labels
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookSubscriptionResponse.EventTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "onchain.activity.detected": .onchainActivityDetected
            case "wallet.activity.detected": .walletActivityDetected
            case "wallet.activity.multi": .walletActivityMulti
            case "wallet.transaction.created": .walletTransactionCreated
            case "wallet.transaction.signed": .walletTransactionSigned
            case "wallet.transaction.broadcast": .walletTransactionBroadcast
            case "wallet.transaction.replaced": .walletTransactionReplaced
            case "wallet.transaction.pending": .walletTransactionPending
            case "wallet.transaction.confirmed": .walletTransactionConfirmed
            case "wallet.transaction.failed": .walletTransactionFailed
            case "wallet.delegation.created": .walletDelegationCreated
            case "wallet.delegation.revoked": .walletDelegationRevoked
            case "wallet.typed_data.signed": .walletTypedDataSigned
            case "wallet.message.signed": .walletMessageSigned
            case "wallet.hash.signed": .walletHashSigned
            case "payments.transfers.quoted": .paymentsTransfersQuoted
            case "payments.transfers.processing": .paymentsTransfersProcessing
            case "payments.transfers.completed": .paymentsTransfersCompleted
            case "payments.transfers.failed": .paymentsTransfersFailed
            case "payments.transfers.expired": .paymentsTransfersExpired
            case "payments.transfers.travel_rule_incomplete": .paymentsTransfersTravelRuleIncomplete
            case "payments.transfers.travel_rule_completed": .paymentsTransfersTravelRuleCompleted
            case "payments.deposit_destinations.initiated": .paymentsDepositDestinationsInitiated
            case "payments.deposit_destinations.activated": .paymentsDepositDestinationsActivated
            case "payments.deposit_destinations.deactivated": .paymentsDepositDestinationsDeactivated
            case "onramp.transaction.created": .onrampTransactionCreated
            case "onramp.transaction.updated": .onrampTransactionUpdated
            case "onramp.transaction.success": .onrampTransactionSuccess
            case "onramp.transaction.failed": .onrampTransactionFailed
            case "offramp.transaction.created": .offrampTransactionCreated
            case "offramp.transaction.updated": .offrampTransactionUpdated
            case "offramp.transaction.success": .offrampTransactionSuccess
            case "offramp.transaction.failed": .offrampTransactionFailed
            case "acceptance.payment_session.created": .acceptancePaymentSessionCreated
            case "acceptance.payment_session.canceled": .acceptancePaymentSessionCanceled
            case "acceptance.payment_session.authorization_pending": .acceptancePaymentSessionAuthorizationPending
            case "acceptance.payment_session.authorization_succeeded": .acceptancePaymentSessionAuthorizationSucceeded
            case "acceptance.payment_session.authorization_failed": .acceptancePaymentSessionAuthorizationFailed
            case "acceptance.payment_session.capture_pending": .acceptancePaymentSessionCapturePending
            case "acceptance.payment_session.capture_succeeded": .acceptancePaymentSessionCaptureSucceeded
            case "acceptance.payment_session.capture_failed": .acceptancePaymentSessionCaptureFailed
            case "acceptance.payment_session.refund_pending": .acceptancePaymentSessionRefundPending
            case "acceptance.payment_session.refund_succeeded": .acceptancePaymentSessionRefundSucceeded
            case "acceptance.payment_session.refund_failed": .acceptancePaymentSessionRefundFailed
            case "acceptance.payment_session.void_pending": .acceptancePaymentSessionVoidPending
            case "acceptance.payment_session.void_succeeded": .acceptancePaymentSessionVoidSucceeded
            case "acceptance.payment_session.void_failed": .acceptancePaymentSessionVoidFailed
            case "acceptance.mandate.created": .acceptanceMandateCreated
            case "acceptance.mandate.canceled": .acceptanceMandateCanceled
            case "acceptance.mandate.approval_initiated": .acceptanceMandateApprovalInitiated
            case "acceptance.mandate.approval_succeeded": .acceptanceMandateApprovalSucceeded
            case "acceptance.mandate.approval_failed": .acceptanceMandateApprovalFailed
            case "acceptance.mandate.revocation_initiated": .acceptanceMandateRevocationInitiated
            case "acceptance.mandate.revocation_succeeded": .acceptanceMandateRevocationSucceeded
            case "acceptance.mandate.revocation_failed": .acceptanceMandateRevocationFailed
            case "acceptance.disbursement.pending": .acceptanceDisbursementPending
            case "acceptance.disbursement.succeeded": .acceptanceDisbursementSucceeded
            case "acceptance.disbursement.failed": .acceptanceDisbursementFailed
            case "acceptance.top_up_link.created": .acceptanceTopUpLinkCreated
            case "acceptance.top_up_link.funds_added": .acceptanceTopUpLinkFundsAdded
            case "health.status.updated": .healthStatusUpdated
            case "health.maintenance.scheduled": .healthMaintenanceScheduled
            case "health.maintenance.started": .healthMaintenanceStarted
            case "health.maintenance.completed": .healthMaintenanceCompleted
            case "health.maintenance.canceled": .healthMaintenanceCanceled
            case "customers.capability.changed": .customersCapabilityChanged
            case "customers.customer.deleted": .customersCustomerDeleted
            case "customers.requirement.changed": .customersRequirementChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onchainActivityDetected: "onchain.activity.detected"
        case .walletActivityDetected: "wallet.activity.detected"
        case .walletActivityMulti: "wallet.activity.multi"
        case .walletTransactionCreated: "wallet.transaction.created"
        case .walletTransactionSigned: "wallet.transaction.signed"
        case .walletTransactionBroadcast: "wallet.transaction.broadcast"
        case .walletTransactionReplaced: "wallet.transaction.replaced"
        case .walletTransactionPending: "wallet.transaction.pending"
        case .walletTransactionConfirmed: "wallet.transaction.confirmed"
        case .walletTransactionFailed: "wallet.transaction.failed"
        case .walletDelegationCreated: "wallet.delegation.created"
        case .walletDelegationRevoked: "wallet.delegation.revoked"
        case .walletTypedDataSigned: "wallet.typed_data.signed"
        case .walletMessageSigned: "wallet.message.signed"
        case .walletHashSigned: "wallet.hash.signed"
        case .paymentsTransfersQuoted: "payments.transfers.quoted"
        case .paymentsTransfersProcessing: "payments.transfers.processing"
        case .paymentsTransfersCompleted: "payments.transfers.completed"
        case .paymentsTransfersFailed: "payments.transfers.failed"
        case .paymentsTransfersExpired: "payments.transfers.expired"
        case .paymentsTransfersTravelRuleIncomplete: "payments.transfers.travel_rule_incomplete"
        case .paymentsTransfersTravelRuleCompleted: "payments.transfers.travel_rule_completed"
        case .paymentsDepositDestinationsInitiated: "payments.deposit_destinations.initiated"
        case .paymentsDepositDestinationsActivated: "payments.deposit_destinations.activated"
        case .paymentsDepositDestinationsDeactivated: "payments.deposit_destinations.deactivated"
        case .onrampTransactionCreated: "onramp.transaction.created"
        case .onrampTransactionUpdated: "onramp.transaction.updated"
        case .onrampTransactionSuccess: "onramp.transaction.success"
        case .onrampTransactionFailed: "onramp.transaction.failed"
        case .offrampTransactionCreated: "offramp.transaction.created"
        case .offrampTransactionUpdated: "offramp.transaction.updated"
        case .offrampTransactionSuccess: "offramp.transaction.success"
        case .offrampTransactionFailed: "offramp.transaction.failed"
        case .acceptancePaymentSessionCreated: "acceptance.payment_session.created"
        case .acceptancePaymentSessionCanceled: "acceptance.payment_session.canceled"
        case .acceptancePaymentSessionAuthorizationPending: "acceptance.payment_session.authorization_pending"
        case .acceptancePaymentSessionAuthorizationSucceeded: "acceptance.payment_session.authorization_succeeded"
        case .acceptancePaymentSessionAuthorizationFailed: "acceptance.payment_session.authorization_failed"
        case .acceptancePaymentSessionCapturePending: "acceptance.payment_session.capture_pending"
        case .acceptancePaymentSessionCaptureSucceeded: "acceptance.payment_session.capture_succeeded"
        case .acceptancePaymentSessionCaptureFailed: "acceptance.payment_session.capture_failed"
        case .acceptancePaymentSessionRefundPending: "acceptance.payment_session.refund_pending"
        case .acceptancePaymentSessionRefundSucceeded: "acceptance.payment_session.refund_succeeded"
        case .acceptancePaymentSessionRefundFailed: "acceptance.payment_session.refund_failed"
        case .acceptancePaymentSessionVoidPending: "acceptance.payment_session.void_pending"
        case .acceptancePaymentSessionVoidSucceeded: "acceptance.payment_session.void_succeeded"
        case .acceptancePaymentSessionVoidFailed: "acceptance.payment_session.void_failed"
        case .acceptanceMandateCreated: "acceptance.mandate.created"
        case .acceptanceMandateCanceled: "acceptance.mandate.canceled"
        case .acceptanceMandateApprovalInitiated: "acceptance.mandate.approval_initiated"
        case .acceptanceMandateApprovalSucceeded: "acceptance.mandate.approval_succeeded"
        case .acceptanceMandateApprovalFailed: "acceptance.mandate.approval_failed"
        case .acceptanceMandateRevocationInitiated: "acceptance.mandate.revocation_initiated"
        case .acceptanceMandateRevocationSucceeded: "acceptance.mandate.revocation_succeeded"
        case .acceptanceMandateRevocationFailed: "acceptance.mandate.revocation_failed"
        case .acceptanceDisbursementPending: "acceptance.disbursement.pending"
        case .acceptanceDisbursementSucceeded: "acceptance.disbursement.succeeded"
        case .acceptanceDisbursementFailed: "acceptance.disbursement.failed"
        case .acceptanceTopUpLinkCreated: "acceptance.top_up_link.created"
        case .acceptanceTopUpLinkFundsAdded: "acceptance.top_up_link.funds_added"
        case .healthStatusUpdated: "health.status.updated"
        case .healthMaintenanceScheduled: "health.maintenance.scheduled"
        case .healthMaintenanceStarted: "health.maintenance.started"
        case .healthMaintenanceCompleted: "health.maintenance.completed"
        case .healthMaintenanceCanceled: "health.maintenance.canceled"
        case .customersCapabilityChanged: "customers.capability.changed"
        case .customersCustomerDeleted: "customers.customer.deleted"
        case .customersRequirementChanged: "customers.requirement.changed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.WebhookSubscriptionResponse {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onchainActivityDetected
        case walletActivityDetected
        case walletActivityMulti
        case walletTransactionCreated
        case walletTransactionSigned
        case walletTransactionBroadcast
        case walletTransactionReplaced
        case walletTransactionPending
        case walletTransactionConfirmed
        case walletTransactionFailed
        case walletDelegationCreated
        case walletDelegationRevoked
        case walletTypedDataSigned
        case walletMessageSigned
        case walletHashSigned
        case paymentsTransfersQuoted
        case paymentsTransfersProcessing
        case paymentsTransfersCompleted
        case paymentsTransfersFailed
        case paymentsTransfersExpired
        case paymentsTransfersTravelRuleIncomplete
        case paymentsTransfersTravelRuleCompleted
        case paymentsDepositDestinationsInitiated
        case paymentsDepositDestinationsActivated
        case paymentsDepositDestinationsDeactivated
        case onrampTransactionCreated
        case onrampTransactionUpdated
        case onrampTransactionSuccess
        case onrampTransactionFailed
        case offrampTransactionCreated
        case offrampTransactionUpdated
        case offrampTransactionSuccess
        case offrampTransactionFailed
        case acceptancePaymentSessionCreated
        case acceptancePaymentSessionCanceled
        case acceptancePaymentSessionAuthorizationPending
        case acceptancePaymentSessionAuthorizationSucceeded
        case acceptancePaymentSessionAuthorizationFailed
        case acceptancePaymentSessionCapturePending
        case acceptancePaymentSessionCaptureSucceeded
        case acceptancePaymentSessionCaptureFailed
        case acceptancePaymentSessionRefundPending
        case acceptancePaymentSessionRefundSucceeded
        case acceptancePaymentSessionRefundFailed
        case acceptancePaymentSessionVoidPending
        case acceptancePaymentSessionVoidSucceeded
        case acceptancePaymentSessionVoidFailed
        case acceptanceMandateCreated
        case acceptanceMandateCanceled
        case acceptanceMandateApprovalInitiated
        case acceptanceMandateApprovalSucceeded
        case acceptanceMandateApprovalFailed
        case acceptanceMandateRevocationInitiated
        case acceptanceMandateRevocationSucceeded
        case acceptanceMandateRevocationFailed
        case acceptanceDisbursementPending
        case acceptanceDisbursementSucceeded
        case acceptanceDisbursementFailed
        case acceptanceTopUpLinkCreated
        case acceptanceTopUpLinkFundsAdded
        case healthStatusUpdated
        case healthMaintenanceScheduled
        case healthMaintenanceStarted
        case healthMaintenanceCompleted
        case healthMaintenanceCanceled
        case customersCapabilityChanged
        case customersCustomerDeleted
        case customersRequirementChanged
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.WebhookSubscriptionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var secret: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Rest
        public var additional: [String: String]

        public init(secret: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, additional: [String: String] = [:]) {
            self.secret = secret
            self.additional = additional
        }
    }
}

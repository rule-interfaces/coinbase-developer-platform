public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mandate: Hashable, Sendable, JSON.Coded {
        @Named("mandateId")
        public var mandateId: String
        public var asset: String
        public var policy: Coinbase.DeveloperPlatform.MandatePolicy
        public var status: Coinbase.DeveloperPlatform.Mandate.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var source: Coinbase.DeveloperPlatform.MandateSourceWallet?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("revocationUrl")
        public var revocationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("approvalRedirect")
        public var approvalRedirect: Coinbase.DeveloperPlatform.PaymentRedirect?
        @Named("revocationRedirect")
        public var revocationRedirect: Coinbase.DeveloperPlatform.PaymentRedirect?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.MandateCustomerDisplay?
        @Named("approvedAt")
        public var approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("canceledAt")
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revokedAt")
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: [String: String]?

        public init(
            mandateId: String,
            asset: String,
            policy: Coinbase.DeveloperPlatform.MandatePolicy,
            status: Coinbase.DeveloperPlatform.Mandate.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            source: Coinbase.DeveloperPlatform.MandateSourceWallet? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            revocationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            approvalRedirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
            revocationRedirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.MandateCustomerDisplay? = nil,
            approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: [String: String]? = nil
        ) {
            self.mandateId = mandateId
            self.asset = asset
            self.policy = policy
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.source = source
            self.expiresAt = expiresAt
            self.url = url
            self.revocationUrl = revocationUrl
            self.approvalRedirect = approvalRedirect
            self.revocationRedirect = revocationRedirect
            self.customerDisplay = customerDisplay
            self.approvedAt = approvedAt
            self.canceledAt = canceledAt
            self.revokedAt = revokedAt
            self.metadata = metadata
        }
    }
}

extension Coinbase.DeveloperPlatform.Mandate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "approval_pending": .approvalPending
            case "approval_succeeded": .approvalSucceeded
            case "approval_failed": .approvalFailed
            case "revocation_pending": .revocationPending
            case "revocation_succeeded": .revocationSucceeded
            case "revocation_failed": .revocationFailed
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .approvalPending: "approval_pending"
        case .approvalSucceeded: "approval_succeeded"
        case .approvalFailed: "approval_failed"
        case .revocationPending: "revocation_pending"
        case .revocationSucceeded: "revocation_succeeded"
        case .revocationFailed: "revocation_failed"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Mandate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case approvalPending
        case approvalSucceeded
        case approvalFailed
        case revocationPending
        case revocationSucceeded
        case revocationFailed
        case canceled
        case other(String)
    }
}

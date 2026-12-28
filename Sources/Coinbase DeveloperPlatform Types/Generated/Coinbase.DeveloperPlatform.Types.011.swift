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
    public struct PaymentSession: Hashable, Sendable, JSON.Coded {
        @Named("paymentSessionId")
        public var paymentSessionId: String?
        @Named("entityId")
        public var entityId: String?
        public var amount: String?
        public var asset: String?
        public var target: Coinbase.DeveloperPlatform.PaymentSessionTarget?
        @Named("autoCapture")
        public var autoCapture: Bool?
        public var expiries: Coinbase.DeveloperPlatform.PaymentExpiries?
        public var source: Coinbase.DeveloperPlatform.PaymentSessionSource?
        public var status: Coinbase.DeveloperPlatform.PaymentSession.Status?
        public var balances: Coinbase.DeveloperPlatform.PaymentSessionBalances?
        public var authorizations: [Coinbase.DeveloperPlatform.Authorization]?
        public var captures: [Coinbase.DeveloperPlatform.Capture]?
        public var voids: [Coinbase.DeveloperPlatform.Void]?
        public var refunds: [Coinbase.DeveloperPlatform.Refund]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("x402Url")
        public var x402Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var redirect: Coinbase.DeveloperPlatform.PaymentRedirect?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.CustomerDisplay?
        public var metadata: [String: String]?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("cancellationReason")
        public var cancellationReason: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            paymentSessionId: String? = nil,
            entityId: String? = nil,
            amount: String? = nil,
            asset: String? = nil,
            target: Coinbase.DeveloperPlatform.PaymentSessionTarget? = nil,
            autoCapture: Bool? = nil,
            expiries: Coinbase.DeveloperPlatform.PaymentExpiries? = nil,
            source: Coinbase.DeveloperPlatform.PaymentSessionSource? = nil,
            status: Coinbase.DeveloperPlatform.PaymentSession.Status? = nil,
            balances: Coinbase.DeveloperPlatform.PaymentSessionBalances? = nil,
            authorizations: [Coinbase.DeveloperPlatform.Authorization]? = nil,
            captures: [Coinbase.DeveloperPlatform.Capture]? = nil,
            voids: [Coinbase.DeveloperPlatform.Void]? = nil,
            refunds: [Coinbase.DeveloperPlatform.Refund]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            x402Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            redirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.CustomerDisplay? = nil,
            metadata: [String: String]? = nil,
            externalReferenceId: String? = nil,
            cancellationReason: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.paymentSessionId = paymentSessionId
            self.entityId = entityId
            self.amount = amount
            self.asset = asset
            self.target = target
            self.autoCapture = autoCapture
            self.expiries = expiries
            self.source = source
            self.status = status
            self.balances = balances
            self.authorizations = authorizations
            self.captures = captures
            self.voids = voids
            self.refunds = refunds
            self.url = url
            self.x402Url = x402Url
            self.redirect = redirect
            self.customerDisplay = customerDisplay
            self.metadata = metadata
            self.externalReferenceId = externalReferenceId
            self.cancellationReason = cancellationReason
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Coinbase.DeveloperPlatform.PaymentSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "canceled": .canceled
            case "authorization_pending": .authorizationPending
            case "authorization_succeeded": .authorizationSucceeded
            case "authorization_failed": .authorizationFailed
            case "capture_pending": .capturePending
            case "capture_succeeded": .captureSucceeded
            case "capture_failed": .captureFailed
            case "void_pending": .voidPending
            case "void_succeeded": .voidSucceeded
            case "void_failed": .voidFailed
            case "refund_pending": .refundPending
            case "refund_succeeded": .refundSucceeded
            case "refund_failed": .refundFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .canceled: "canceled"
        case .authorizationPending: "authorization_pending"
        case .authorizationSucceeded: "authorization_succeeded"
        case .authorizationFailed: "authorization_failed"
        case .capturePending: "capture_pending"
        case .captureSucceeded: "capture_succeeded"
        case .captureFailed: "capture_failed"
        case .voidPending: "void_pending"
        case .voidSucceeded: "void_succeeded"
        case .voidFailed: "void_failed"
        case .refundPending: "refund_pending"
        case .refundSucceeded: "refund_succeeded"
        case .refundFailed: "refund_failed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.PaymentSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case canceled
        case authorizationPending
        case authorizationSucceeded
        case authorizationFailed
        case capturePending
        case captureSucceeded
        case captureFailed
        case voidPending
        case voidSucceeded
        case voidFailed
        case refundPending
        case refundSucceeded
        case refundFailed
        case other(String)
    }
}

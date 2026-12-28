public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentExpiries: Hashable, Sendable, JSON.Coded {
        @Named("authorizationExpiresAt")
        public var authorizationExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("captureExpiresAt")
        public var captureExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("refundExpiresAt")
        public var refundExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            authorizationExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            captureExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            refundExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.authorizationExpiresAt = authorizationExpiresAt
            self.captureExpiresAt = captureExpiresAt
            self.refundExpiresAt = refundExpiresAt
        }
    }
}

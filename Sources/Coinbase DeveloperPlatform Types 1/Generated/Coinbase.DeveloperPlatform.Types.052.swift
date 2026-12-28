public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampVerificationConfirmation: Hashable, Sendable, JSON.Coded {
        @Named("verificationId")
        public var verificationId: String
        @Named("verificationExpiresAt")
        public var verificationExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(verificationId: String, verificationExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.verificationId = verificationId
            self.verificationExpiresAt = verificationExpiresAt
        }
    }
}

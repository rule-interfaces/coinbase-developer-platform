public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IosAttestationChallenge: Hashable, Sendable, JSON.Coded {
        public var challenge: String
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(challenge: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.challenge = challenge
            self.expiresAt = expiresAt
        }
    }
}

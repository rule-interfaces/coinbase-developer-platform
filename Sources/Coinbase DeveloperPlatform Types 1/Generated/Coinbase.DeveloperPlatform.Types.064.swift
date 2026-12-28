public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampLimitUpgradeEmbeddedResponse: Hashable, Sendable, JSON.Coded {
        @Named("upgradeUrl")
        public var upgradeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(upgradeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.upgradeUrl = upgradeUrl
            self.expiresAt = expiresAt
        }
    }
}

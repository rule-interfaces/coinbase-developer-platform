public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampSession: Hashable, Sendable, JSON.Coded {
        @Named("onrampUrl")
        public var onrampUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(onrampUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.onrampUrl = onrampUrl
        }
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentRedirect: Hashable, Sendable, JSON.Coded {
        @Named("failureUrl")
        public var failureUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("successUrl")
        public var successUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(failureUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, successUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.failureUrl = failureUrl
            self.successUrl = successUrl
        }
    }
}

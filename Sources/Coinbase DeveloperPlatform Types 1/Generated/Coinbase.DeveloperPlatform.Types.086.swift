public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentError: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(code: String? = nil, message: String? = nil, occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.code = code
            self.message = message
            self.occurredAt = occurredAt
        }
    }
}

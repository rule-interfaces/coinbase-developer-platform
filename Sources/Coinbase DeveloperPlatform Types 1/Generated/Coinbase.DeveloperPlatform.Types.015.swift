import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnchainSignedPayload: Hashable, Sendable, JSON.Coded {
        @Named("payloadId")
        public var payloadId: String?
        public var signature: String?

        public init(payloadId: String? = nil, signature: String? = nil) {
            self.payloadId = payloadId
            self.signature = signature
        }
    }
}

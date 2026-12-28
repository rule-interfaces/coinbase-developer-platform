import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ExactEvmPayload: Hashable, Sendable, JSON.Coded {
        public var signature: String
        public var authorization: Coinbase.DeveloperPlatform.X402ExactEvmPayload.Authorization

        public init(signature: String, authorization: Coinbase.DeveloperPlatform.X402ExactEvmPayload.Authorization) {
            self.signature = signature
            self.authorization = authorization
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ExactEvmPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authorization: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String
        public var value: String
        @Named("validAfter")
        public var validAfter: String
        @Named("validBefore")
        public var validBefore: String
        public var nonce: String

        public init(from: String, to: String, value: String, validAfter: String, validBefore: String, nonce: String) {
            self.from = from
            self.to = to
            self.value = value
            self.validAfter = validAfter
            self.validBefore = validBefore
            self.nonce = nonce
        }
    }
}

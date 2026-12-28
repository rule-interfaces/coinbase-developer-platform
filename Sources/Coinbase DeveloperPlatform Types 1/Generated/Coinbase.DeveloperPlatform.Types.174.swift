import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ExactEvmPermit2Payload: Hashable, Sendable, JSON.Coded {
        public var signature: String
        @Named("permit2Authorization")
        public var permit2Authorization: Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization

        public init(signature: String, permit2Authorization: Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization) {
            self.signature = signature
            self.permit2Authorization = permit2Authorization
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permitted: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var amount: String

        public init(token: String, amount: String) {
            self.token = token
            self.amount = amount
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Witness: Hashable, Sendable, JSON.Coded {
        public var to: String
        @Named("validAfter")
        public var validAfter: String
        public var extra: String?

        public init(to: String, validAfter: String, extra: String? = nil) {
            self.to = to
            self.validAfter = validAfter
            self.extra = extra
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permit2Authorization: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var permitted: Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization.Permitted
        public var spender: String
        public var nonce: String
        public var deadline: String
        public var witness: Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization.Witness

        public init(
            from: String,
            permitted: Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization.Permitted,
            spender: String,
            nonce: String,
            deadline: String,
            witness: Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.Permit2Authorization.Witness
        ) {
            self.from = from
            self.permitted = permitted
            self.spender = spender
            self.nonce = nonce
            self.deadline = deadline
            self.witness = witness
        }
    }
}

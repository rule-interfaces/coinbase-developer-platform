import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402V1PaymentPayload: Hashable, Sendable, JSON.Coded {
        @Named("x402Version")
        public var x402Version: Int64
        public let scheme: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Scheme
        public var network: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Network
        public var payload: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Payload

        public init(x402Version: Int64, network: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Network, payload: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Payload) {
            self.x402Version = x402Version
            self.network = network
            self.payload = payload
            self.scheme = .exact
        }

        private init(
            x402Version: Int64,
            scheme: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Scheme,
            network: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Network,
            payload: Coinbase.DeveloperPlatform.X402V1PaymentPayload.Payload
        ) {
            self.x402Version = x402Version
            self.scheme = scheme
            self.network = network
            self.payload = payload
        }
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentPayload.Scheme {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentPayload.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "solana": .solana
            case "solana-devnet": .solanaDevnet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .solana: "solana"
        case .solanaDevnet: "solana-devnet"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentPayload.Payload {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["signature", "authorization"]) {
                    return .x402ExactEvmPayload(try Coinbase.DeveloperPlatform.X402ExactEvmPayload.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["signature", "permit2Authorization"]) {
                    return .x402ExactEvmPermit2Payload(try Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.coder.parse(json: json))
                }
                if json.isObject && Coinbase.DeveloperPlatform.has(json, ["transaction"]) {
                    return .x402ExactSolanaPayload(try Coinbase.DeveloperPlatform.X402ExactSolanaPayload.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .x402ExactEvmPayload(let value): try Coinbase.DeveloperPlatform.X402ExactEvmPayload.coder.json(value)
                case .x402ExactEvmPermit2Payload(let value): try Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload.coder.json(value)
                case .x402ExactSolanaPayload(let value): try Coinbase.DeveloperPlatform.X402ExactSolanaPayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentPayload {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exact
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentPayload {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case solana
        case solanaDevnet
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentPayload {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case x402ExactEvmPayload(Coinbase.DeveloperPlatform.X402ExactEvmPayload)
        indirect case x402ExactEvmPermit2Payload(Coinbase.DeveloperPlatform.X402ExactEvmPermit2Payload)
        indirect case x402ExactSolanaPayload(Coinbase.DeveloperPlatform.X402ExactSolanaPayload)
        case other(JSON)
    }
}

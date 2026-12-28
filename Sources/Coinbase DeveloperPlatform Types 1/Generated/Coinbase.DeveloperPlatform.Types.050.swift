import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402SupportedPaymentKind: Hashable, Sendable, JSON.Coded {
        @Named("x402Version")
        public var x402Version: Int64
        public var scheme: Coinbase.DeveloperPlatform.X402SupportedPaymentKind.Scheme
        public var network: Coinbase.DeveloperPlatform.X402SupportedPaymentKind.Network
        public var extra: JSON?

        public init(x402Version: Int64, scheme: Coinbase.DeveloperPlatform.X402SupportedPaymentKind.Scheme, network: Coinbase.DeveloperPlatform.X402SupportedPaymentKind.Network, extra: JSON? = nil) {
            self.x402Version = x402Version
            self.scheme = scheme
            self.network = network
            self.extra = extra
        }
    }
}

extension Coinbase.DeveloperPlatform.X402SupportedPaymentKind.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "upto": .upto
            case "batch-settlement": .batchSettlement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .upto: "upto"
        case .batchSettlement: "batch-settlement"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402SupportedPaymentKind.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base-sepolia": .baseSepolia
            case "base": .base
            case "solana-devnet": .solanaDevnet
            case "solana": .solana
            case "eip155:8453": .eip1558453
            case "eip155:84532": .eip15584532
            case "eip155:137": .eip155137
            case "eip155:42161": .eip15542161
            case "eip155:143": .eip155143
            case "eip155:480": .eip155480
            case "eip155:4801": .eip1554801
            case "solana:5eykt4UsFv8P8NJdTREpY1vzqKqZKvdp": .solana5Eykt4UsFv8P8NjdTrepY1vzqKqZKvdp
            case "solana:EtWTRABZaYq6iMfeYKouRu166VU2xqa1": .solanaEtWtrabzaYq6iMfeYKouRu166Vu2xqa1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baseSepolia: "base-sepolia"
        case .base: "base"
        case .solanaDevnet: "solana-devnet"
        case .solana: "solana"
        case .eip1558453: "eip155:8453"
        case .eip15584532: "eip155:84532"
        case .eip155137: "eip155:137"
        case .eip15542161: "eip155:42161"
        case .eip155143: "eip155:143"
        case .eip155480: "eip155:480"
        case .eip1554801: "eip155:4801"
        case .solana5Eykt4UsFv8P8NjdTrepY1vzqKqZKvdp: "solana:5eykt4UsFv8P8NJdTREpY1vzqKqZKvdp"
        case .solanaEtWtrabzaYq6iMfeYKouRu166Vu2xqa1: "solana:EtWTRABZaYq6iMfeYKouRu166VU2xqa1"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402SupportedPaymentKind {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case upto
        case batchSettlement
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.X402SupportedPaymentKind {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseSepolia
        case base
        case solanaDevnet
        case solana
        case eip1558453
        case eip15584532
        case eip155137
        case eip15542161
        case eip155143
        case eip155480
        case eip1554801
        case solana5Eykt4UsFv8P8NjdTrepY1vzqKqZKvdp
        case solanaEtWtrabzaYq6iMfeYKouRu166Vu2xqa1
        case other(String)
    }
}

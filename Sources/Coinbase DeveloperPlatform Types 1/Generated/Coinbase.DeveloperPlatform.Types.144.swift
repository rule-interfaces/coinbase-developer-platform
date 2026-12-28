import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402V2PaymentRequirements: Hashable, Sendable, JSON.Coded {
        public var scheme: Coinbase.DeveloperPlatform.X402V2PaymentRequirements.Scheme
        public var network: Coinbase.DeveloperPlatform.X402V2PaymentRequirements.Network
        public var asset: String
        public var amount: String
        @Named("payTo")
        public var payTo: String
        @Named("maxTimeoutSeconds")
        public var maxTimeoutSeconds: Int64
        public var extra: JSON?

        public init(
            scheme: Coinbase.DeveloperPlatform.X402V2PaymentRequirements.Scheme,
            network: Coinbase.DeveloperPlatform.X402V2PaymentRequirements.Network,
            asset: String,
            amount: String,
            payTo: String,
            maxTimeoutSeconds: Int64,
            extra: JSON? = nil
        ) {
            self.scheme = scheme
            self.network = network
            self.asset = asset
            self.amount = amount
            self.payTo = payTo
            self.maxTimeoutSeconds = maxTimeoutSeconds
            self.extra = extra
        }
    }
}

extension Coinbase.DeveloperPlatform.X402V2PaymentRequirements.Scheme {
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

extension Coinbase.DeveloperPlatform.X402V2PaymentRequirements.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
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

extension Coinbase.DeveloperPlatform.X402V2PaymentRequirements {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case upto
        case batchSettlement
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.X402V2PaymentRequirements {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

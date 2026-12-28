import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferDetails: Hashable, Sendable, JSON.Coded {
        @Named("depositDestination")
        public var depositDestination: Coinbase.DeveloperPlatform.DepositDestinationReference?
        @Named("onchainTransactions")
        public var onchainTransactions: [Coinbase.DeveloperPlatform.TransferDetails.OnchainTransactions]?
        @Named("travelRule")
        public var travelRule: Coinbase.DeveloperPlatform.TransferDetails.TravelRule?

        public init(
            depositDestination: Coinbase.DeveloperPlatform.DepositDestinationReference? = nil,
            onchainTransactions: [Coinbase.DeveloperPlatform.TransferDetails.OnchainTransactions]? = nil,
            travelRule: Coinbase.DeveloperPlatform.TransferDetails.TravelRule? = nil
        ) {
            self.depositDestination = depositDestination
            self.onchainTransactions = onchainTransactions
            self.travelRule = travelRule
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferDetails.OnchainTransactions.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "ethereum": .ethereum
            case "solana": .solana
            case "arbitrum": .arbitrum
            case "optimism": .optimism
            case "polygon": .polygon
            case "monad": .monad
            case "sui": .sui
            case "avacchain": .avacchain
            case "tempo": .tempo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .ethereum: "ethereum"
        case .solana: "solana"
        case .arbitrum: "arbitrum"
        case .optimism: "optimism"
        case .polygon: "polygon"
        case .monad: "monad"
        case .sui: "sui"
        case .avacchain: "avacchain"
        case .tempo: "tempo"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferDetails.OnchainTransactions {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case ethereum
        case solana
        case arbitrum
        case optimism
        case polygon
        case monad
        case sui
        case avacchain
        case tempo
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.TransferDetails.TravelRule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incomplete": .incomplete
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incomplete: "incomplete"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferDetails.TravelRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incomplete
        case completed
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.TransferDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnchainTransactions: Hashable, Sendable, JSON.Coded {
        @Named("transactionHash")
        public var transactionHash: String
        public var network: Coinbase.DeveloperPlatform.TransferDetails.OnchainTransactions.Network

        public init(transactionHash: String, network: Coinbase.DeveloperPlatform.TransferDetails.OnchainTransactions.Network) {
            self.transactionHash = transactionHash
            self.network = network
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelRule: Hashable, Sendable, JSON.Coded {
        public var status: Coinbase.DeveloperPlatform.TransferDetails.TravelRule.Status?
        @Named("statusMessage")
        public var statusMessage: String?

        public init(status: Coinbase.DeveloperPlatform.TransferDetails.TravelRule.Status? = nil, statusMessage: String? = nil) {
            self.status = status
            self.statusMessage = statusMessage
        }
    }
}

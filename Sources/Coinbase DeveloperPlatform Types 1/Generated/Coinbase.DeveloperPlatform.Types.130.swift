import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserEvmTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public var network: Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.Network
        public var transaction: String

        public init(userId: String, address: String, network: Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.Network, transaction: String) {
            self.userId = userId
            self.address = address
            self.network = network
            self.transaction = transaction
            self.operation = .sendEndUserEvmTransaction
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.Operation,
            userId: String,
            address: String,
            network: Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.Network,
            transaction: String
        ) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.network = network
            self.transaction = transaction
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            case "avalanche": .avalanche
            case "polygon": .polygon
            case "optimism": .optimism
            case "arbitrum": .arbitrum
            case "arbitrum-sepolia": .arbitrumSepolia
            case "world": .world
            case "world-sepolia": .worldSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .avalanche: "avalanche"
        case .polygon: "polygon"
        case .optimism: "optimism"
        case .arbitrum: "arbitrum"
        case .arbitrumSepolia: "arbitrum-sepolia"
        case .world: "world"
        case .worldSepolia: "world-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserEvmTransaction
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserEvmTransactionSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case ethereum
        case ethereumSepolia
        case avalanche
        case polygon
        case optimism
        case arbitrum
        case arbitrumSepolia
        case world
        case worldSepolia
        case other(String)
    }
}

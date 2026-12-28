public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEvmTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.Operation
        public var address: String
        public var transaction: String
        public var network: Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.Network

        public init(address: String, transaction: String, network: Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.Network) {
            self.address = address
            self.transaction = transaction
            self.network = network
            self.operation = .sendEvmTransaction
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.Operation,
            address: String,
            transaction: String,
            network: Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.Network
        ) {
            self.operation = operation
            self.address = address
            self.transaction = transaction
            self.network = network
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput.Network {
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

extension Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEvmTransaction
    }
}

extension Coinbase.DeveloperPlatform.SendEvmTransactionSimulationInput {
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

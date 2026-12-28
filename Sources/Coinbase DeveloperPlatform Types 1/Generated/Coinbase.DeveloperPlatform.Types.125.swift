public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignSolTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.Operation
        public var address: String
        public var transaction: String
        public var network: Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.Network?

        public init(address: String, transaction: String, network: Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.Network? = nil) {
            self.address = address
            self.transaction = transaction
            self.network = network
            self.operation = .signSolTransaction
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.Operation,
            address: String,
            transaction: String,
            network: Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.Network?
        ) {
            self.operation = operation
            self.address = address
            self.transaction = transaction
            self.network = network
        }
    }
}

extension Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "solana": .solana
            case "solana-devnet": .solanaDevnet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .solana: "solana"
        case .solanaDevnet: "solana-devnet"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSolTransaction
    }
}

extension Coinbase.DeveloperPlatform.SignSolTransactionSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case solanaDevnet
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignEndUserSolTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public var transaction: String
        public var network: Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.Network?

        public init(userId: String, address: String, transaction: String, network: Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.Network? = nil) {
            self.userId = userId
            self.address = address
            self.transaction = transaction
            self.network = network
            self.operation = .signEndUserSolTransaction
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.Operation,
            userId: String,
            address: String,
            transaction: String,
            network: Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.Network?
        ) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.transaction = transaction
            self.network = network
        }
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput.Network {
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

extension Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signEndUserSolTransaction
    }
}

extension Coinbase.DeveloperPlatform.SignEndUserSolTransactionSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case solanaDevnet
        case other(String)
    }
}

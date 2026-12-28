import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserSolTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public var network: Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.Network
        public var transaction: String
        @Named("useCdpSponsor")
        public var useCdpSponsor: Bool?

        public init(userId: String, address: String, network: Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.Network, transaction: String, useCdpSponsor: Bool? = nil) {
            self.userId = userId
            self.address = address
            self.network = network
            self.transaction = transaction
            self.useCdpSponsor = useCdpSponsor
            self.operation = .sendEndUserSolTransaction
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.Operation,
            userId: String,
            address: String,
            network: Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.Network,
            transaction: String,
            useCdpSponsor: Bool?
        ) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.network = network
            self.transaction = transaction
            self.useCdpSponsor = useCdpSponsor
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput.Network {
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

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserSolTransaction
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolTransactionSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case solanaDevnet
        case other(String)
    }
}

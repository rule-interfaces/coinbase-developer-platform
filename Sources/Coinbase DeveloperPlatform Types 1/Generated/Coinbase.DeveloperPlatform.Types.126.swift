import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendSolTransactionSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.Operation
        public var network: Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.Network
        public var transaction: String
        @Named("useCdpSponsor")
        public var useCdpSponsor: Bool?

        public init(network: Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.Network, transaction: String, useCdpSponsor: Bool? = nil) {
            self.network = network
            self.transaction = transaction
            self.useCdpSponsor = useCdpSponsor
            self.operation = .sendSolTransaction
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.Operation,
            network: Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.Network,
            transaction: String,
            useCdpSponsor: Bool?
        ) {
            self.operation = operation
            self.network = network
            self.transaction = transaction
            self.useCdpSponsor = useCdpSponsor
        }
    }
}

extension Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput.Network {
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

extension Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendSolTransaction
    }
}

extension Coinbase.DeveloperPlatform.SendSolTransactionSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case solanaDevnet
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEndUserSolAssetSimulationInput: Hashable, Sendable, JSON.Coded {
        public let operation: Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Operation
        @Named("userId")
        public var userId: String
        public var address: String
        public let asset: Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Asset
        public var to: String
        public var amount: String
        public var network: Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Network
        @Named("createRecipientAta")
        public var createRecipientAta: Bool?
        @Named("useCdpSponsor")
        public var useCdpSponsor: Bool?

        public init(
            userId: String,
            address: String,
            to: String,
            amount: String,
            network: Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Network,
            createRecipientAta: Bool? = nil,
            useCdpSponsor: Bool? = nil
        ) {
            self.userId = userId
            self.address = address
            self.to = to
            self.amount = amount
            self.network = network
            self.createRecipientAta = createRecipientAta
            self.useCdpSponsor = useCdpSponsor
            self.operation = .sendEndUserSolAsset
            self.asset = .usdc
        }

        private init(
            operation: Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Operation,
            userId: String,
            address: String,
            asset: Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Asset,
            to: String,
            amount: String,
            network: Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Network,
            createRecipientAta: Bool?,
            useCdpSponsor: Bool?
        ) {
            self.operation = operation
            self.userId = userId
            self.address = address
            self.asset = asset
            self.to = to
            self.amount = amount
            self.network = network
            self.createRecipientAta = createRecipientAta
            self.useCdpSponsor = useCdpSponsor
        }
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Operation {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Asset {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput.Network {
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

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEndUserSolAsset
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput {
    public enum Asset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usdc
    }
}

extension Coinbase.DeveloperPlatform.SendEndUserSolAssetSimulationInput {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case solanaDevnet
        case other(String)
    }
}

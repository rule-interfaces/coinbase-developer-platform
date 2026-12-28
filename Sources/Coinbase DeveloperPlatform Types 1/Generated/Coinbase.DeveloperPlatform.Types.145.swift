import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402V1PaymentRequirements: Hashable, Sendable, JSON.Coded {
        public let scheme: Coinbase.DeveloperPlatform.X402V1PaymentRequirements.Scheme
        public var network: Coinbase.DeveloperPlatform.X402V1PaymentRequirements.Network
        @Named("maxAmountRequired")
        public var maxAmountRequired: String
        public var resource: String
        public var description: String
        @Named("mimeType")
        public var mimeType: String
        @Named("payTo")
        public var payTo: String
        @Named("maxTimeoutSeconds")
        public var maxTimeoutSeconds: Int64
        public var asset: String
        @Named("outputSchema")
        public var outputSchema: JSON?
        public var extra: JSON?

        public init(
            network: Coinbase.DeveloperPlatform.X402V1PaymentRequirements.Network,
            maxAmountRequired: String,
            resource: String,
            description: String,
            mimeType: String,
            payTo: String,
            maxTimeoutSeconds: Int64,
            asset: String,
            outputSchema: JSON? = nil,
            extra: JSON? = nil
        ) {
            self.network = network
            self.maxAmountRequired = maxAmountRequired
            self.resource = resource
            self.description = description
            self.mimeType = mimeType
            self.payTo = payTo
            self.maxTimeoutSeconds = maxTimeoutSeconds
            self.asset = asset
            self.outputSchema = outputSchema
            self.extra = extra
            self.scheme = .exact
        }

        private init(
            scheme: Coinbase.DeveloperPlatform.X402V1PaymentRequirements.Scheme,
            network: Coinbase.DeveloperPlatform.X402V1PaymentRequirements.Network,
            maxAmountRequired: String,
            resource: String,
            description: String,
            mimeType: String,
            payTo: String,
            maxTimeoutSeconds: Int64,
            asset: String,
            outputSchema: JSON?,
            extra: JSON?
        ) {
            self.scheme = scheme
            self.network = network
            self.maxAmountRequired = maxAmountRequired
            self.resource = resource
            self.description = description
            self.mimeType = mimeType
            self.payTo = payTo
            self.maxTimeoutSeconds = maxTimeoutSeconds
            self.asset = asset
            self.outputSchema = outputSchema
            self.extra = extra
        }
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentRequirements.Scheme {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentRequirements.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "solana": .solana
            case "solana-devnet": .solanaDevnet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .solana: "solana"
        case .solanaDevnet: "solana-devnet"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentRequirements {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exact
    }
}

extension Coinbase.DeveloperPlatform.X402V1PaymentRequirements {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case solana
        case solanaDevnet
        case other(String)
    }
}

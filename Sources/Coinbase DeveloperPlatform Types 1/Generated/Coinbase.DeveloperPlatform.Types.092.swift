public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTargetWallet: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var network: Coinbase.DeveloperPlatform.PaymentTargetWallet.Network?

        public init(address: String, network: Coinbase.DeveloperPlatform.PaymentTargetWallet.Network? = nil) {
            self.address = address
            self.network = network
        }
    }
}

extension Coinbase.DeveloperPlatform.PaymentTargetWallet.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.PaymentTargetWallet {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case other(String)
    }
}

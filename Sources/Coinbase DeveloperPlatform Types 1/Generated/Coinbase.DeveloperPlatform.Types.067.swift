public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalancesAsset: Hashable, Sendable, JSON.Coded {
        public var symbol: String
        public var type: Coinbase.DeveloperPlatform.BalancesAsset.TypeValue
        public var name: String
        public var decimals: Int64

        public init(symbol: String, type: Coinbase.DeveloperPlatform.BalancesAsset.TypeValue, name: String, decimals: Int64) {
            self.symbol = symbol
            self.type = type
            self.name = name
            self.decimals = decimals
        }
    }
}

extension Coinbase.DeveloperPlatform.BalancesAsset.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fiat": .fiat
            case "crypto": .crypto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiat: "fiat"
        case .crypto: "crypto"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.BalancesAsset {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiat
        case crypto
        case other(String)
    }
}

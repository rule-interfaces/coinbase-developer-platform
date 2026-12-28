public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFee: Hashable, Sendable, JSON.Coded {
        public var type: Coinbase.DeveloperPlatform.TransferFee.TypeValue
        public var amount: String
        public var asset: String

        public init(type: Coinbase.DeveloperPlatform.TransferFee.TypeValue, amount: String, asset: String) {
            self.type = type
            self.amount = amount
            self.asset = asset
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferFee.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank": .bank
            case "conversion": .conversion
            case "network": .network
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "bank"
        case .conversion: "conversion"
        case .network: "network"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferFee {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case conversion
        case network
        case other
        case otherValue(String)
    }
}

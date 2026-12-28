public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampOrderFee: Hashable, Sendable, JSON.Coded {
        public var type: Coinbase.DeveloperPlatform.OnrampOrderFee.TypeValue
        public var amount: String
        public var currency: String

        public init(type: Coinbase.DeveloperPlatform.OnrampOrderFee.TypeValue, amount: String, currency: String) {
            self.type = type
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampOrderFee.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FEE_TYPE_NETWORK": .feeTypeNetwork
            case "FEE_TYPE_EXCHANGE": .feeTypeExchange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .feeTypeNetwork: "FEE_TYPE_NETWORK"
        case .feeTypeExchange: "FEE_TYPE_EXCHANGE"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampOrderFee {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case feeTypeNetwork
        case feeTypeExchange
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferAmountCriterion: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.TransferAmountCriterion.TypeValue
        public var currency: Coinbase.DeveloperPlatform.TransferAmountCriterion.Currency
        public var amount: String
        public var `operator`: String

        public init(currency: Coinbase.DeveloperPlatform.TransferAmountCriterion.Currency, amount: String, operator: String) {
            self.currency = currency
            self.amount = amount
            self.`operator` = `operator`
            self.type = .transferAmount
        }

        private init(type: Coinbase.DeveloperPlatform.TransferAmountCriterion.TypeValue, currency: Coinbase.DeveloperPlatform.TransferAmountCriterion.Currency, amount: String, operator: String) {
            self.type = type
            self.currency = currency
            self.amount = amount
            self.`operator` = `operator`
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferAmountCriterion.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.TransferAmountCriterion.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usd": .usd
            case "eur": .eur
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usd: "usd"
        case .eur: "eur"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.TransferAmountCriterion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferAmount
    }
}

extension Coinbase.DeveloperPlatform.TransferAmountCriterion {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usd
        case eur
        case other(String)
    }
}

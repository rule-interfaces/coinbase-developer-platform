import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDepositDestinationFiat: Hashable, Sendable, JSON.Coded {
        public let currency: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat.Currency
        @Named("paymentRail")
        public var paymentRail: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat.PaymentRail?

        public init(paymentRail: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat.PaymentRail? = nil) {
            self.paymentRail = paymentRail
            self.currency = .usd
        }

        private init(currency: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat.Currency, paymentRail: Coinbase.DeveloperPlatform.CreateDepositDestinationFiat.PaymentRail?) {
            self.currency = currency
            self.paymentRail = paymentRail
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateDepositDestinationFiat.Currency {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.CreateDepositDestinationFiat.PaymentRail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "fedwire": .fedwire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .fedwire: "fedwire"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateDepositDestinationFiat {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd
    }
}

extension Coinbase.DeveloperPlatform.CreateDepositDestinationFiat {
    public enum PaymentRail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case fedwire
        case other(String)
    }
}

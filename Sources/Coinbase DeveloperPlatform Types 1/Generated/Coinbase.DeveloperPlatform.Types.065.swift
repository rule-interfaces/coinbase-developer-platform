import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampUserLimit: Hashable, Sendable, JSON.Coded {
        @Named("limitType")
        public var limitType: Coinbase.DeveloperPlatform.OnrampUserLimit.LimitType
        public var limit: String
        public var remaining: String
        public var currency: String?

        public init(limitType: Coinbase.DeveloperPlatform.OnrampUserLimit.LimitType, limit: String, remaining: String, currency: String? = nil) {
            self.limitType = limitType
            self.limit = limit
            self.remaining = remaining
            self.currency = currency
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampUserLimit.LimitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekly_spending": .weeklySpending
            case "lifetime_transactions": .lifetimeTransactions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weeklySpending: "weekly_spending"
        case .lifetimeTransactions: "lifetime_transactions"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampUserLimit {
    public enum LimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weeklySpending
        case lifetimeTransactions
        case other(String)
    }
}

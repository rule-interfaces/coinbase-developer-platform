import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampLimitUpgrade: Hashable, Sendable, JSON.Coded {
        @Named("limitType")
        public var limitType: Coinbase.DeveloperPlatform.OnrampLimitUpgrade.LimitType
        @Named("maxUpgrade")
        public var maxUpgrade: String

        public init(limitType: Coinbase.DeveloperPlatform.OnrampLimitUpgrade.LimitType, maxUpgrade: String) {
            self.limitType = limitType
            self.maxUpgrade = maxUpgrade
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampLimitUpgrade.LimitType {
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

extension Coinbase.DeveloperPlatform.OnrampLimitUpgrade {
    public enum LimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weeklySpending
        case lifetimeTransactions
        case other(String)
    }
}

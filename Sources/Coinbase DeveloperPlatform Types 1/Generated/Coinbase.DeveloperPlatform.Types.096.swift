public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandatePolicyPeriodCap: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var period: Coinbase.DeveloperPlatform.MandatePolicyPeriodCap.Period

        public init(amount: String, period: Coinbase.DeveloperPlatform.MandatePolicyPeriodCap.Period) {
            self.amount = amount
            self.period = period
        }
    }
}

extension Coinbase.DeveloperPlatform.MandatePolicyPeriodCap.Period {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.MandatePolicyPeriodCap {
    public enum Period: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

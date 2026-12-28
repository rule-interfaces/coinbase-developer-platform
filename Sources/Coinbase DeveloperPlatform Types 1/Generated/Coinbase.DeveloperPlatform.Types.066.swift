import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampLimitUpgradeOption: Hashable, Sendable, JSON.Coded {
        public var status: Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption.Status
        public var fields: [Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption.Fields]
        @Named("limitUpgrades")
        public var limitUpgrades: [Coinbase.DeveloperPlatform.OnrampLimitUpgrade]

        public init(
            status: Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption.Status,
            fields: [Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption.Fields],
            limitUpgrades: [Coinbase.DeveloperPlatform.OnrampLimitUpgrade]
        ) {
            self.status = status
            self.fields = fields
            self.limitUpgrades = limitUpgrades
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unrequested": .unrequested
            case "resubmit": .resubmit
            case "pending": .pending
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unrequested: "unrequested"
        case .resubmit: "resubmit"
        case .pending: "pending"
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption.Fields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ssnLast4": .ssnLast4
            case "dateOfBirth": .dateOfBirth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ssnLast4: "ssnLast4"
        case .dateOfBirth: "dateOfBirth"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrequested
        case resubmit
        case pending
        case active
        case inactive
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.OnrampLimitUpgradeOption {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ssnLast4
        case dateOfBirth
        case other(String)
    }
}

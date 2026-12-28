public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requirement: Hashable, Sendable, JSON.Coded {
        public var status: Coinbase.DeveloperPlatform.Requirement.Status
        public var deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var impact: [Coinbase.DeveloperPlatform.Requirement.Impact]?
        @Named("tosVersions")
        public var tosVersions: [Coinbase.DeveloperPlatform.TermsOfService]?
        @Named("taxForms")
        public var taxForms: [String]?

        public init(
            status: Coinbase.DeveloperPlatform.Requirement.Status,
            deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            impact: [Coinbase.DeveloperPlatform.Requirement.Impact]? = nil,
            tosVersions: [Coinbase.DeveloperPlatform.TermsOfService]? = nil,
            taxForms: [String]? = nil
        ) {
            self.status = status
            self.deadline = deadline
            self.impact = impact
            self.tosVersions = tosVersions
            self.taxForms = taxForms
        }
    }
}

extension Coinbase.DeveloperPlatform.Requirement.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "due": .due
            case "past_due": .pastDue
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .due: "due"
        case .pastDue: "past_due"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Requirement.Impact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custodyCrypto": .custodyCrypto
            case "custodyFiat": .custodyFiat
            case "custodyStablecoin": .custodyStablecoin
            case "tradeCrypto": .tradeCrypto
            case "tradeStablecoin": .tradeStablecoin
            case "transferCrypto": .transferCrypto
            case "transferFiat": .transferFiat
            case "transferStablecoin": .transferStablecoin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custodyCrypto: "custodyCrypto"
        case .custodyFiat: "custodyFiat"
        case .custodyStablecoin: "custodyStablecoin"
        case .tradeCrypto: "tradeCrypto"
        case .tradeStablecoin: "tradeStablecoin"
        case .transferCrypto: "transferCrypto"
        case .transferFiat: "transferFiat"
        case .transferStablecoin: "transferStablecoin"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Requirement {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case due
        case pastDue
        case pending
        case rejected
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.Requirement {
    public enum Impact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custodyCrypto
        case custodyFiat
        case custodyStablecoin
        case tradeCrypto
        case tradeStablecoin
        case transferCrypto
        case transferFiat
        case transferStablecoin
        case other(String)
    }
}

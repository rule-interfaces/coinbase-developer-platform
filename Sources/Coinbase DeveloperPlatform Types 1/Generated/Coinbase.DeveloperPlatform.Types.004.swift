public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var type: Coinbase.DeveloperPlatform.Account.TypeValue
        public var owner: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?

        public init(
            accountId: String,
            type: Coinbase.DeveloperPlatform.Account.TypeValue,
            owner: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil
        ) {
            self.accountId = accountId
            self.type = type
            self.owner = owner
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
        }
    }
}

extension Coinbase.DeveloperPlatform.Account.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prime": .prime
            case "business": .business
            case "cdp": .cdp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prime: "prime"
        case .business: "business"
        case .cdp: "cdp"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Account {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prime
        case business
        case cdp
        case other(String)
    }
}

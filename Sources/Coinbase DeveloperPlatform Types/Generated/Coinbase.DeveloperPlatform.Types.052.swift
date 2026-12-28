public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoDepositDestination: Hashable, Sendable, JSON.Coded {
        @Named("depositDestinationId")
        public var depositDestinationId: String
        @Named("accountId")
        public var accountId: String
        public let type: Coinbase.DeveloperPlatform.CryptoDepositDestination.TypeValue
        public var crypto: Coinbase.DeveloperPlatform.DepositDestinationCrypto
        public var status: Coinbase.DeveloperPlatform.CryptoDepositDestination.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var target: Coinbase.DeveloperPlatform.DepositDestinationTarget?
        public var metadata: [String: String]?

        public init(
            depositDestinationId: String,
            accountId: String,
            crypto: Coinbase.DeveloperPlatform.DepositDestinationCrypto,
            status: Coinbase.DeveloperPlatform.CryptoDepositDestination.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            target: Coinbase.DeveloperPlatform.DepositDestinationTarget? = nil,
            metadata: [String: String]? = nil
        ) {
            self.depositDestinationId = depositDestinationId
            self.accountId = accountId
            self.crypto = crypto
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.target = target
            self.metadata = metadata
            self.type = .crypto
        }

        private init(
            depositDestinationId: String,
            accountId: String,
            type: Coinbase.DeveloperPlatform.CryptoDepositDestination.TypeValue,
            crypto: Coinbase.DeveloperPlatform.DepositDestinationCrypto,
            status: Coinbase.DeveloperPlatform.CryptoDepositDestination.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            target: Coinbase.DeveloperPlatform.DepositDestinationTarget?,
            metadata: [String: String]?
        ) {
            self.depositDestinationId = depositDestinationId
            self.accountId = accountId
            self.type = type
            self.crypto = crypto
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.target = target
            self.metadata = metadata
        }
    }
}

extension Coinbase.DeveloperPlatform.CryptoDepositDestination.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.CryptoDepositDestination.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.CryptoDepositDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crypto
    }
}

extension Coinbase.DeveloperPlatform.CryptoDepositDestination {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

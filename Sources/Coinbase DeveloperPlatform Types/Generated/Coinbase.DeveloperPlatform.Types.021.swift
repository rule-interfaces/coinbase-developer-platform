public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmUserOperation: Hashable, Sendable, JSON.Coded {
        public var network: Coinbase.DeveloperPlatform.EvmUserOperation.Network
        @Named("userOpHash")
        public var userOpHash: String
        public var calls: [Coinbase.DeveloperPlatform.EvmCall]
        public var status: Coinbase.DeveloperPlatform.EvmUserOperation.Status
        @Named("transactionHash")
        public var transactionHash: String?
        public var receipts: [Coinbase.DeveloperPlatform.UserOperationReceipt]?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            network: Coinbase.DeveloperPlatform.EvmUserOperation.Network,
            userOpHash: String,
            calls: [Coinbase.DeveloperPlatform.EvmCall],
            status: Coinbase.DeveloperPlatform.EvmUserOperation.Status,
            transactionHash: String? = nil,
            receipts: [Coinbase.DeveloperPlatform.UserOperationReceipt]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.network = network
            self.userOpHash = userOpHash
            self.calls = calls
            self.status = status
            self.transactionHash = transactionHash
            self.receipts = receipts
            self.expiresAt = expiresAt
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmUserOperation.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base-sepolia": .baseSepolia
            case "base": .base
            case "arbitrum": .arbitrum
            case "optimism": .optimism
            case "zora": .zora
            case "polygon": .polygon
            case "bnb": .bnb
            case "avalanche": .avalanche
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baseSepolia: "base-sepolia"
        case .base: "base"
        case .arbitrum: "arbitrum"
        case .optimism: "optimism"
        case .zora: "zora"
        case .polygon: "polygon"
        case .bnb: "bnb"
        case .avalanche: "avalanche"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmUserOperation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "signed": .signed
            case "broadcast": .broadcast
            case "complete": .complete
            case "dropped": .dropped
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .signed: "signed"
        case .broadcast: "broadcast"
        case .complete: "complete"
        case .dropped: "dropped"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmUserOperation {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseSepolia
        case base
        case arbitrum
        case optimism
        case zora
        case polygon
        case bnb
        case avalanche
        case ethereum
        case ethereumSepolia
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.EvmUserOperation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case signed
        case broadcast
        case complete
        case dropped
        case failed
        case other(String)
    }
}

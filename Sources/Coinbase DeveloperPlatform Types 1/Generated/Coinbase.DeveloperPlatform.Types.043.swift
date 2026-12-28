public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmEip7702DelegationOperation: Hashable, Sendable, JSON.Coded {
        @Named("delegationOperationId")
        public var delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation.Status
        public var network: Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation.Network
        @Named("transactionHash")
        public var transactionHash: String?
        @Named("delegateAddress")
        public var delegateAddress: String?

        public init(
            delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation.Status,
            network: Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation.Network,
            transactionHash: String? = nil,
            delegateAddress: String? = nil
        ) {
            self.delegationOperationId = delegationOperationId
            self.status = status
            self.network = network
            self.transactionHash = transactionHash
            self.delegateAddress = delegateAddress
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "PENDING": .pending
            case "SUBMITTED": .submitted
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .pending: "PENDING"
        case .submitted: "SUBMITTED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base-sepolia": .baseSepolia
            case "base": .base
            case "arbitrum": .arbitrum
            case "optimism": .optimism
            case "polygon": .polygon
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
        case .polygon: "polygon"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case pending
        case submitted
        case completed
        case failed
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.EvmEip7702DelegationOperation {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseSepolia
        case base
        case arbitrum
        case optimism
        case polygon
        case ethereum
        case ethereumSepolia
        case other(String)
    }
}

public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delegation: Delegation.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts"
        \.address
        "eip7702/delegation"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create.Network
        @Named("enableSpendPermissions")
        public var enableSpendPermissions: Bool?

        public init(network: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create.Network, enableSpendPermissions: Bool? = nil) {
            self.network = network
            self.enableSpendPermissions = enableSpendPermissions
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("delegationOperationId")
        public var delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.delegationOperationId = delegationOperationId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create.Network {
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

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702.Delegation.Request.Create {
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

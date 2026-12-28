import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transaction: Transaction.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts"
        \.address
        "send/transaction"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create.Network
        public var transaction: String

        public init(network: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create.Network, transaction: String) {
            self.network = network
            self.transaction = transaction
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("transactionHash")
        public var transactionHash: String

        public init(transactionHash: String) {
            self.transactionHash = transactionHash
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            case "avalanche": .avalanche
            case "polygon": .polygon
            case "optimism": .optimism
            case "arbitrum": .arbitrum
            case "arbitrum-sepolia": .arbitrumSepolia
            case "world": .world
            case "world-sepolia": .worldSepolia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .avalanche: "avalanche"
        case .polygon: "polygon"
        case .optimism: "optimism"
        case .arbitrum: "arbitrum"
        case .arbitrumSepolia: "arbitrum-sepolia"
        case .world: "world"
        case .worldSepolia: "world-sepolia"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send.Transaction.Request.Create {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case ethereum
        case ethereumSepolia
        case avalanche
        case polygon
        case optimism
        case arbitrum
        case arbitrumSepolia
        case world
        case worldSepolia
        case other(String)
    }
}

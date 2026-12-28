public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrepareAndSend: PrepareAndSend.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/smart-accounts"
        \.address
        "user-operations/prepare-and-send"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create.Network
        public var calls: [Coinbase.DeveloperPlatform.EvmCall]
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("paymasterContext")
        public var paymasterContext: JSON?

        public init(
            network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create.Network,
            calls: [Coinbase.DeveloperPlatform.EvmCall],
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil
        ) {
            self.network = network
            self.calls = calls
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create.Network {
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

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend.Request.Create {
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

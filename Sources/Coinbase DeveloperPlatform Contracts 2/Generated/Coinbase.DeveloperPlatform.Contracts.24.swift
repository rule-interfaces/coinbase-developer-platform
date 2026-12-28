public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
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

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/smart-accounts"
        \.address
        "spend-permissions/revoke"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create.Network
        @Named("permissionHash")
        public var permissionHash: String
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create.Network,
            permissionHash: String,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.network = network
            self.permissionHash = permissionHash
            self.paymasterUrl = paymasterUrl
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            case "optimism": .optimism
            case "arbitrum": .arbitrum
            case "avalanche": .avalanche
            case "polygon": .polygon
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
        case .optimism: "optimism"
        case .arbitrum: "arbitrum"
        case .avalanche: "avalanche"
        case .polygon: "polygon"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.Revoke.Request.Create {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case ethereum
        case ethereumSepolia
        case optimism
        case arbitrum
        case avalanche
        case polygon
        case other(String)
    }
}

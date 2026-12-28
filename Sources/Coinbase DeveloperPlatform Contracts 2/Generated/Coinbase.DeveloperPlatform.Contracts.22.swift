public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserOperations: UserOperations.Interface, Sendable {
        public protocol Interface {
            var prepareAndSend: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.PrepareAndSend { get }
            func create(
                address: String,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation
            func get(address: String, userOpHash: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation
            func send(
                address: String,
                userOpHash: String,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Send
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/smart-accounts"
        \.address
        "user-operations"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/smart-accounts"
        \.address
        "user-operations"
        \.userOpHash
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/smart-accounts"
        \.address
        "user-operations"
        \.userOpHash
        "send"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Send.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create.Network
        public var calls: [Coinbase.DeveloperPlatform.EvmCall]
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("paymasterContext")
        public var paymasterContext: JSON?
        @Named("dataSuffix")
        public var dataSuffix: String?

        public init(
            network: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create.Network,
            calls: [Coinbase.DeveloperPlatform.EvmCall],
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil,
            dataSuffix: String? = nil
        ) {
            self.network = network
            self.calls = calls
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
            self.dataSuffix = dataSuffix
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        public var signature: String

        public init(signature: String) {
            self.signature = signature
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create.Network {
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

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations.Request.Create {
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

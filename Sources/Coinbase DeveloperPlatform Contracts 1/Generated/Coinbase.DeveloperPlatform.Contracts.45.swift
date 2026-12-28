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

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delegation: Delegation.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateQuery,
                _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "evm/eip7702/delegation"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?
        public var xDeveloperAuth: String?

        public init(xIdempotencyKey: String? = nil, xDeveloperAuth: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xDeveloperAuth = xDeveloperAuth
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var network: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.Create.Network
        @Named("enableSpendPermissions")
        public var enableSpendPermissions: Bool?
        @Named("walletSecretId")
        public var walletSecretId: String?

        public init(
            address: String,
            network: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.Create.Network,
            enableSpendPermissions: Bool? = nil,
            walletSecretId: String? = nil
        ) {
            self.address = address
            self.network = network
            self.enableSpendPermissions = enableSpendPermissions
            self.walletSecretId = walletSecretId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("delegationOperationId")
        public var delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(delegationOperationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.delegationOperationId = delegationOperationId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key", "X-Developer-Auth"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey, xDeveloperAuth: values.xDeveloperAuth)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?
        @Named("X-Developer-Auth")
        public var xDeveloperAuth: String?

        public init(xIdempotencyKey: String? = nil, xDeveloperAuth: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xDeveloperAuth = xDeveloperAuth
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.Create.Network {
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

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Eip7702.Delegation.Request.Create {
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

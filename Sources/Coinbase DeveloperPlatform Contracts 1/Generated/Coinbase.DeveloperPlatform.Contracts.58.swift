import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                address: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateQuery,
                _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure)
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "address"
        \.address
        "delegation/revoke"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xDeveloperAuth: String?
        public var xIdempotencyKey: String?

        public init(xDeveloperAuth: String? = nil, xIdempotencyKey: String? = nil) {
            self.xDeveloperAuth = xDeveloperAuth
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("walletSecretId")
        public var walletSecretId: String?

        public init(walletSecretId: String? = nil) {
            self.walletSecretId = walletSecretId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateHeaders {
    public static var names: [String] { ["X-Developer-Auth", "X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xDeveloperAuth: values.xDeveloperAuth, xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xDeveloperAuth: xDeveloperAuth, xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Address.Delegation.Revoke.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Developer-Auth")
        public var xDeveloperAuth: String?
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xDeveloperAuth: String? = nil, xIdempotencyKey: String? = nil) {
            self.xDeveloperAuth = xDeveloperAuth
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

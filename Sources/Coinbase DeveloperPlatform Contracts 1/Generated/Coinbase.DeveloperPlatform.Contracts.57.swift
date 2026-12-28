public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delegation: Delegation.Interface, Sendable {
        public protocol Interface {
            var revoke: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Revoke { get }
            func get(
                userId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Reply.Get
            func delete(
                userId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteQuery,
                _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.Delete
            ) async throws(Coinbase.DeveloperPlatform.Failure)
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "delegation"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "delegation"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.Delete.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xDeveloperAuth: String?
        public var xIdempotencyKey: String?

        public init(xDeveloperAuth: String? = nil, xIdempotencyKey: String? = nil) {
            self.xDeveloperAuth = xDeveloperAuth
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("walletSecretId")
        public var walletSecretId: String?

        public init(walletSecretId: String? = nil) {
            self.walletSecretId = walletSecretId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.expiresAt = expiresAt
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteHeaders {
    public static var names: [String] { ["X-Developer-Auth", "X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xDeveloperAuth: values.xDeveloperAuth, xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xDeveloperAuth: xDeveloperAuth, xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Delegation.Request.DeleteHeaders {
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

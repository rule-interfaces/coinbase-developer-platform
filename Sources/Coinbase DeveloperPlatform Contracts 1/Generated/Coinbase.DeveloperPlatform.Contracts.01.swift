import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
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

extension CoinbaseDeveloperPlatformContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.AppliedAccountPolicy
            func replace(
                accountId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.ReplaceHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.Replace
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.AccountPolicy
            func delete(accountId: String, _ headers: CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.DeleteHeaders) async throws(Coinbase.DeveloperPlatform.Failure)
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/accounts"
        \.accountId
        "policy"
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "platform/v2/accounts"
        \.accountId
        "policy"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.ReplaceHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.Replace.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "platform/v2/accounts"
        \.accountId
        "policy"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.DeleteHeaders.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("accountPolicyId")
        public var accountPolicyId: String

        public init(accountPolicyId: String) {
            self.accountPolicyId = accountPolicyId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.ReplaceHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.ReplaceHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.DeleteHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Policy.Request.DeleteHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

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

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var policy: CoinbaseDeveloperPlatformContracts1.Accounts.Policy { get }
            var balances: CoinbaseDeveloperPlatformContracts1.Accounts.Balances { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Accounts.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.Accounts.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Accounts.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Account
            func get(accountId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Account
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/accounts"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/accounts"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Accounts.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Accounts.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/accounts"
        \.accountId
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var owner: Coinbase.DeveloperPlatform.Joined<String>?
        public var type: CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery.TypeValue?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            owner: Coinbase.DeveloperPlatform.Joined<String>? = nil,
            type: CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery.TypeValue? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.owner = owner
            self.type = type
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var owner: String?
        public var name: String?
        public var compliance: Coinbase.DeveloperPlatform.Compliance?

        public init(owner: String? = nil, name: String? = nil, compliance: Coinbase.DeveloperPlatform.Compliance? = nil) {
            self.owner = owner
            self.name = name
            self.compliance = compliance
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var accounts: [Coinbase.DeveloperPlatform.Account]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(accounts: [Coinbase.DeveloperPlatform.Account], nextPageToken: String? = nil) {
            self.accounts = accounts
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case prime
        case business
        case cdp
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

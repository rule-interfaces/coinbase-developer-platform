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

extension CoinbaseDeveloperPlatformContracts2.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmartAccounts: SmartAccounts.Interface, Sendable {
        public protocol Interface {
            var byName: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.ByName { get }
            var userOperations: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.UserOperations { get }
            var spendPermissions: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions { get }
            var lend: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmSmartAccount
            func get(address: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmSmartAccount
            func update(
                address: String,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.Update
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmSmartAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/smart-accounts"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/smart-accounts"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/smart-accounts"
        \.address
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "platform/v2/evm/smart-accounts"
        \.address
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.Update.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var owners: [String]
        public var name: String?

        public init(owners: [String], name: String? = nil) {
            self.owners = owners
            self.name = name
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var accounts: [Coinbase.DeveloperPlatform.EvmSmartAccount]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(accounts: [Coinbase.DeveloperPlatform.EvmSmartAccount], nextPageToken: String? = nil) {
            self.accounts = accounts
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

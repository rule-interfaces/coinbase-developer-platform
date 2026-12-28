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
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var byName: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.ByName { get }
            var send: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Send { get }
            var sign: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign { get }
            var eip7702: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Eip7702 { get }
            var `import`: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import { get }
            var export: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Export { get }
            var lend: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount
            func get(address: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount
            func update(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.UpdateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Update
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount
            func exportAddress(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddressHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddress
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Reply.ExportAddress
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/accounts"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/accounts"
        \.address
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "platform/v2/evm/accounts"
        \.address
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.UpdateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Update.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.ExportAddress: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts"
        \.address
        "export"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddressHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddress.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request {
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

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("accountPolicy")
        public var accountPolicy: String?

        public init(name: String? = nil, accountPolicy: String? = nil) {
            self.name = name
            self.accountPolicy = accountPolicy
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("accountPolicy")
        public var accountPolicy: String?

        public init(name: String? = nil, accountPolicy: String? = nil) {
            self.name = name
            self.accountPolicy = accountPolicy
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request {
    public struct ExportAddressHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportAddress: Hashable, Sendable, JSON.Coded {
        @Named("exportEncryptionKey")
        public var exportEncryptionKey: String

        public init(exportEncryptionKey: String) {
            self.exportEncryptionKey = exportEncryptionKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var accounts: [Coinbase.DeveloperPlatform.EvmAccount]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(accounts: [Coinbase.DeveloperPlatform.EvmAccount], nextPageToken: String? = nil) {
            self.accounts = accounts
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportAddress: Hashable, Sendable, JSON.Coded {
        @Named("encryptedPrivateKey")
        public var encryptedPrivateKey: String

        public init(encryptedPrivateKey: String) {
            self.encryptedPrivateKey = encryptedPrivateKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.UpdateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.UpdateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddressHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.ExportAddressHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

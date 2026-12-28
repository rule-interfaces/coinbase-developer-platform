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

extension CoinbaseDeveloperPlatformContracts2.Solana {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var byName: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.ByName { get }
            var `import`: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Import { get }
            var export: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Export { get }
            var sign: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign { get }
            var send: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount
            func get(address: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount
            func update(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.UpdateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.Update
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SolanaAccount
            func exportAddress(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddressHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddress
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Reply.ExportAddress
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/solana/accounts"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/solana/accounts"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/solana/accounts"
        \.address
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "platform/v2/solana/accounts"
        \.address
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.UpdateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.Update.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.ExportAddress: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/solana/accounts"
        \.address
        "export"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddressHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddress.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request {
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

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request {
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

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request {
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

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request {
    public struct ExportAddressHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportAddress: Hashable, Sendable, JSON.Coded {
        @Named("exportEncryptionKey")
        public var exportEncryptionKey: String

        public init(exportEncryptionKey: String) {
            self.exportEncryptionKey = exportEncryptionKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var accounts: [Coinbase.DeveloperPlatform.SolanaAccount]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(accounts: [Coinbase.DeveloperPlatform.SolanaAccount], nextPageToken: String? = nil) {
            self.accounts = accounts
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportAddress: Hashable, Sendable, JSON.Coded {
        @Named("encryptedPrivateKey")
        public var encryptedPrivateKey: String

        public init(encryptedPrivateKey: String) {
            self.encryptedPrivateKey = encryptedPrivateKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.UpdateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.UpdateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddressHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Request.ExportAddressHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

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
    public struct EndUsers: EndUsers.Interface, Sendable {
        public protocol Interface {
            var auth: CoinbaseDeveloperPlatformContracts1.EndUsers.Auth { get }
            var lookup: CoinbaseDeveloperPlatformContracts1.EndUsers.Lookup { get }
            var `import`: CoinbaseDeveloperPlatformContracts1.EndUsers.Import { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser
            func get(userId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser
            func evm(
                userId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmHeaders,
                _ request: JSON
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.Evm
            func evmSmartAccount(
                userId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccountHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccount
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.EvmSmartAccount
            func solana(
                userId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.SolanaHeaders,
                _ request: JSON
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EndUsers.Reply.Solana
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/end-users"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/end-users"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("platform/v2/end-users/lookup")
        "platform/v2/end-users"
        \.userId
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Evm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/end-users"
        \.userId
        "evm"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmHeaders.self)
        HTTP.Body.json(JSON.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.EvmSmartAccount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/end-users"
        \.userId
        "evm-smart-account"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccountHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccount.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Solana: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/end-users"
        \.userId
        "solana"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EndUsers.Request.SolanaHeaders.self)
        HTTP.Body.json(JSON.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var sort: Coinbase.DeveloperPlatform.Joined<CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery.Sort>?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, sort: Coinbase.DeveloperPlatform.Joined<CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery.Sort>? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.sort = sort
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethods")
        public var authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod]
        @Named("userId")
        public var userId: String?
        @Named("evmAccount")
        public var evmAccount: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create.EvmAccount?
        @Named("solanaAccount")
        public var solanaAccount: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create.SolanaAccount?

        public init(
            authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod],
            userId: String? = nil,
            evmAccount: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create.EvmAccount? = nil,
            solanaAccount: CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create.SolanaAccount? = nil
        ) {
            self.authenticationMethods = authenticationMethods
            self.userId = userId
            self.evmAccount = evmAccount
            self.solanaAccount = solanaAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request {
    public struct EvmHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request {
    public struct EvmSmartAccountHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmSmartAccount: Hashable, Sendable, JSON.Coded {
        @Named("enableSpendPermissions")
        public var enableSpendPermissions: Bool?

        public init(enableSpendPermissions: Bool? = nil) {
            self.enableSpendPermissions = enableSpendPermissions
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request {
    public struct SolanaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("endUsers")
        public var endUsers: [Coinbase.DeveloperPlatform.EndUser]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(endUsers: [Coinbase.DeveloperPlatform.EndUser], nextPageToken: String? = nil) {
            self.endUsers = endUsers
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evm: Hashable, Sendable, JSON.Coded {
        @Named("evmAccount")
        public var evmAccount: Coinbase.DeveloperPlatform.EndUserEvmAccount

        public init(evmAccount: Coinbase.DeveloperPlatform.EndUserEvmAccount) {
            self.evmAccount = evmAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmSmartAccount: Hashable, Sendable, JSON.Coded {
        @Named("evmSmartAccount")
        public var evmSmartAccount: Coinbase.DeveloperPlatform.EndUserEvmSmartAccount

        public init(evmSmartAccount: Coinbase.DeveloperPlatform.EndUserEvmSmartAccount) {
            self.evmSmartAccount = evmSmartAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Solana: Hashable, Sendable, JSON.Coded {
        @Named("solanaAccount")
        public var solanaAccount: Coinbase.DeveloperPlatform.EndUserSolanaAccount

        public init(solanaAccount: Coinbase.DeveloperPlatform.EndUserSolanaAccount) {
            self.solanaAccount = solanaAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case createdAtAsc = "createdAt=asc"
        case createdAtDesc = "createdAt=desc"
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmAccount: Hashable, Sendable, JSON.Coded {
        @Named("createSmartAccount")
        public var createSmartAccount: Bool?
        @Named("enableSpendPermissions")
        public var enableSpendPermissions: Bool?

        public init(createSmartAccount: Bool? = nil, enableSpendPermissions: Bool? = nil) {
            self.createSmartAccount = createSmartAccount
            self.enableSpendPermissions = enableSpendPermissions
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolanaAccount: Hashable, Sendable, JSON.Coded {
        @Named("createSmartAccount")
        public var createSmartAccount: Bool?

        public init(createSmartAccount: Bool? = nil) {
            self.createSmartAccount = createSmartAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccountHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.EvmSmartAccountHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.SolanaHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Request.SolanaHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

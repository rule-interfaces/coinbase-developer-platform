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

extension CoinbaseDeveloperPlatformContracts1.EndUsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EndUser
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/end-users/import"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        @Named("authenticationMethods")
        public var authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod]
        @Named("encryptedPrivateKey")
        public var encryptedPrivateKey: String
        @Named("keyType")
        public var keyType: CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create.KeyType

        public init(
            userId: String,
            authenticationMethods: [Coinbase.DeveloperPlatform.AuthenticationMethod],
            encryptedPrivateKey: String,
            keyType: CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create.KeyType
        ) {
            self.userId = userId
            self.authenticationMethods = authenticationMethods
            self.encryptedPrivateKey = encryptedPrivateKey
            self.keyType = keyType
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "evm": .evm
            case "solana": .solana
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evm: "evm"
        case .solana: "solana"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EndUsers.Import.Request.Create {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evm
        case solana
        case other(String)
    }
}

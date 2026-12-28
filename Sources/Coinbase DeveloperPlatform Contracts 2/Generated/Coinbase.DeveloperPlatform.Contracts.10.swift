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

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmAccount
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts/import"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("encryptedPrivateKey")
        public var encryptedPrivateKey: String
        public var name: String?
        @Named("accountPolicy")
        public var accountPolicy: String?

        public init(encryptedPrivateKey: String, name: String? = nil, accountPolicy: String? = nil) {
            self.encryptedPrivateKey = encryptedPrivateKey
            self.name = name
            self.accountPolicy = accountPolicy
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Import.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

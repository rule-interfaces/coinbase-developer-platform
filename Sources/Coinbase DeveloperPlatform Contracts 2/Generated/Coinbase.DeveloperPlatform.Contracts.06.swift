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

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TypedData: TypedData.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts"
        \.address
        "sign/typed-data"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: Coinbase.DeveloperPlatform.EIP712Domain
        public var types: JSON
        @Named("primaryType")
        public var primaryType: String
        public var message: JSON

        public init(domain: Coinbase.DeveloperPlatform.EIP712Domain, types: JSON, primaryType: String, message: JSON) {
            self.domain = domain
            self.types = types
            self.primaryType = primaryType
            self.message = message
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var signature: String

        public init(signature: String) {
            self.signature = signature
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

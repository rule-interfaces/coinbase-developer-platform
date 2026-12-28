import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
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
    public struct Sign: Sign.Interface, Sendable {
        public protocol Interface {
            var transaction: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Transaction { get }
            var message: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Message { get }
            var typedData: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.TypedData { get }
            func callAsFunction(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunctionHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunction
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Reply.CallAsFunction
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts"
        \.address
        "sign"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunction.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign {
    public enum RequestValues {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var hash: String

        public init(hash: String) {
            self.hash = hash
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var signature: String

        public init(signature: String) {
            self.signature = signature
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Sign.RequestValues.CallAsFunctionHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

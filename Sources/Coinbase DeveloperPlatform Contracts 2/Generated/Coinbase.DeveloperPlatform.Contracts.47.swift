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

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Message: Message.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/solana/accounts"
        \.address
        "sign/message"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var encoding: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create.Encoding?

        public init(message: String, encoding: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create.Encoding? = nil) {
            self.message = message
            self.encoding = encoding
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var signature: String

        public init(signature: String) {
            self.signature = signature
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "utf8": .utf8
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .utf8: "utf8"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Sign.Message.Request.Create {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case utf8
        case base64
        case other(String)
    }
}

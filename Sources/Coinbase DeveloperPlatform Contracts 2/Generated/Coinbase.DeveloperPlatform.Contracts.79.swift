public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Email
import Email_Form
import Email_JSON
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

extension CoinbaseDeveloperPlatformContracts2.Onramp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verifications: Verifications.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnrampVerificationInitiation
            func submit(
                verificationId: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.SubmitHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Submit
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.OnrampVerificationConfirmation
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/verifications"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/onramp/verifications"
        \.verificationId
        "submit"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.SubmitHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Submit.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var channel: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Channel
        public var destination: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Destination

        public init(
            channel: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Channel,
            destination: CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Destination
        ) {
            self.channel = channel
            self.destination = destination
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request {
    public struct SubmitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        @Named("otpCode")
        public var otpCode: String

        public init(otpCode: String) {
            self.otpCode = otpCode
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create.Destination {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .email(try Coder::Coder.Text<Email::Email.Address>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .email(let value): try Coder::Coder.Text<Email::Email.Address>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case email
        case other(String)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.Create {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case email(Coder::Coder.Text<Email::Email.Address>)
        case other(JSON)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.SubmitHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Onramp.Verifications.Request.SubmitHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

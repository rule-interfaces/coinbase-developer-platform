public import Coder
public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.X402 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402ValidateResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Validate: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/x402/validate"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Validate {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var resource: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var method: CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create.Method?

        public init(resource: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create.Method? = nil) {
            self.resource = resource
            self.method = method
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Validate.Request.Create {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

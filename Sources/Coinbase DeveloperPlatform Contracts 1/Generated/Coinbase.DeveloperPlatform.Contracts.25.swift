public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.Acceptance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopUpLinks: TopUpLinks.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.TopUpLink
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/acceptance/top-up-links"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("topUpAmount")
        public var topUpAmount: String
        public let asset: CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create.Asset
        @Named("orderTotalAmount")
        public var orderTotalAmount: String?
        @Named("redirectUrl")
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.TopUpCustomerDisplayInput?

        public init(
            topUpAmount: String,
            orderTotalAmount: String? = nil,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.TopUpCustomerDisplayInput? = nil
        ) {
            self.topUpAmount = topUpAmount
            self.orderTotalAmount = orderTotalAmount
            self.redirectUrl = redirectUrl
            self.customerDisplay = customerDisplay
            self.asset = .usdc
        }

        private init(
            topUpAmount: String,
            asset: CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create.Asset,
            orderTotalAmount: String?,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            customerDisplay: Coinbase.DeveloperPlatform.TopUpCustomerDisplayInput?
        ) {
            self.topUpAmount = topUpAmount
            self.asset = asset
            self.orderTotalAmount = orderTotalAmount
            self.redirectUrl = redirectUrl
            self.customerDisplay = customerDisplay
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create.Asset {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Acceptance.TopUpLinks.Request.Create {
    public enum Asset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usdc
    }
}

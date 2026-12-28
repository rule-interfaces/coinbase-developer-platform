public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            var requirements: CoinbaseDeveloperPlatformContracts1.Customers.Requirements { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.Customers.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Customers.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.Customers.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Customers.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer
            func get(customerId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer
            func update(
                customerId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.Customers.Request.UpdateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Customers.Request.Update
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Customer
            func delete(customerId: String, _ headers: CoinbaseDeveloperPlatformContracts1.Customers.Request.DeleteHeaders) async throws(Coinbase.DeveloperPlatform.Failure)
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Customers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/customers"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Customers.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/customers"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Customers.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Customers.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("platform/v2/customers/requirements")
        "platform/v2/customers"
        \.customerId
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "platform/v2/customers"
        \.customerId
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Customers.Request.UpdateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Customers.Request.Update.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "platform/v2/customers"
        \.customerId
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Customers.Request.DeleteHeaders.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request {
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

extension CoinbaseDeveloperPlatformContracts1.Customers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: CoinbaseDeveloperPlatformContracts1.Customers.Request.Create.TypeValue
        public var capabilities: Coinbase.DeveloperPlatform.CapabilitiesMapInput?
        public var individual: Coinbase.DeveloperPlatform.IndividualInput?
        @Named("projectIds")
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("tosAcceptances")
        public var tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]?
        @Named("taxAttestations")
        public var taxAttestations: [Coinbase.DeveloperPlatform.UsW9Attestation]?
        public var compliance: Coinbase.DeveloperPlatform.Compliance?

        public init(
            capabilities: Coinbase.DeveloperPlatform.CapabilitiesMapInput? = nil,
            individual: Coinbase.DeveloperPlatform.IndividualInput? = nil,
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]? = nil,
            taxAttestations: [Coinbase.DeveloperPlatform.UsW9Attestation]? = nil,
            compliance: Coinbase.DeveloperPlatform.Compliance? = nil
        ) {
            self.capabilities = capabilities
            self.individual = individual
            self.projectIds = projectIds
            self.tosAcceptances = tosAcceptances
            self.taxAttestations = taxAttestations
            self.compliance = compliance
            self.type = .individual
        }

        private init(
            type: CoinbaseDeveloperPlatformContracts1.Customers.Request.Create.TypeValue,
            capabilities: Coinbase.DeveloperPlatform.CapabilitiesMapInput?,
            individual: Coinbase.DeveloperPlatform.IndividualInput?,
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?,
            tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]?,
            taxAttestations: [Coinbase.DeveloperPlatform.UsW9Attestation]?,
            compliance: Coinbase.DeveloperPlatform.Compliance?
        ) {
            self.type = type
            self.capabilities = capabilities
            self.individual = individual
            self.projectIds = projectIds
            self.tosAcceptances = tosAcceptances
            self.taxAttestations = taxAttestations
            self.compliance = compliance
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var capabilities: Coinbase.DeveloperPlatform.CapabilitiesMapInput?
        public var individual: Coinbase.DeveloperPlatform.IndividualInput?
        @Named("projectIds")
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("tosAcceptances")
        public var tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]?
        @Named("taxAttestations")
        public var taxAttestations: [Coinbase.DeveloperPlatform.UsW9Attestation]?
        public var compliance: Coinbase.DeveloperPlatform.Compliance?

        public init(
            type: String? = nil,
            capabilities: Coinbase.DeveloperPlatform.CapabilitiesMapInput? = nil,
            individual: Coinbase.DeveloperPlatform.IndividualInput? = nil,
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]? = nil,
            taxAttestations: [Coinbase.DeveloperPlatform.UsW9Attestation]? = nil,
            compliance: Coinbase.DeveloperPlatform.Compliance? = nil
        ) {
            self.type = type
            self.capabilities = capabilities
            self.individual = individual
            self.projectIds = projectIds
            self.tosAcceptances = tosAcceptances
            self.taxAttestations = taxAttestations
            self.compliance = compliance
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var customers: [Coinbase.DeveloperPlatform.Customer]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(customers: [Coinbase.DeveloperPlatform.Customer], nextPageToken: String? = nil) {
            self.customers = customers
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case individual
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.UpdateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.UpdateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.DeleteHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Customers.Request.DeleteHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mandates: Mandates.Interface, Sendable {
        public protocol Interface {
            var revocations: CoinbaseDeveloperPlatformContracts1.Mandates.Revocations { get }
            var approvals: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals { get }
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Mandates.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.Mandates.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Mandates.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Mandate
            func get(mandateId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Mandate
            func cancel(
                mandateId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.Mandates.Request.CancelHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Mandates.Request.Cancel
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Mandate
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Mandates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/mandates"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/mandates"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Mandates.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Mandates.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/mandates"
        \.mandateId
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/mandates"
        \.mandateId
        "cancel"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Mandates.Request.CancelHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Mandates.Request.Cancel.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var address: String?
        public var network: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Network?
        public var status: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Status?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(
            address: String? = nil,
            network: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Network? = nil,
            status: CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Status? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.address = address
            self.network = network
            self.status = status
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var asset: String
        public var policy: Coinbase.DeveloperPlatform.MandatePolicy?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("approvalRedirect")
        public var approvalRedirect: Coinbase.DeveloperPlatform.PaymentRedirect?
        @Named("revocationRedirect")
        public var revocationRedirect: Coinbase.DeveloperPlatform.PaymentRedirect?
        @Named("customerDisplay")
        public var customerDisplay: Coinbase.DeveloperPlatform.MandateCustomerDisplay?
        public var metadata: [String: String]?

        public init(
            asset: String,
            policy: Coinbase.DeveloperPlatform.MandatePolicy? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            approvalRedirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
            revocationRedirect: Coinbase.DeveloperPlatform.PaymentRedirect? = nil,
            customerDisplay: Coinbase.DeveloperPlatform.MandateCustomerDisplay? = nil,
            metadata: [String: String]? = nil
        ) {
            self.asset = asset
            self.policy = policy
            self.expiresAt = expiresAt
            self.approvalRedirect = approvalRedirect
            self.revocationRedirect = revocationRedirect
            self.customerDisplay = customerDisplay
            self.metadata = metadata
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var mandates: [Coinbase.DeveloperPlatform.Mandate]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(mandates: [Coinbase.DeveloperPlatform.Mandate], nextPageToken: String? = nil) {
            self.mandates = mandates
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Network {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery {
    public enum Network: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case arbitrum
        case arbitrumSepolia = "arbitrum-sepolia"
        case avalanche
        case base
        case baseSepolia = "base-sepolia"
        case ethereum
        case ethereumSepolia = "ethereum-sepolia"
        case optimism
        case optimismSepolia = "optimism-sepolia"
        case polygon
        case polygonAmoy = "polygon-amoy"
        case solana
        case solanaDevnet = "solana-devnet"
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case created
        case approvalPending = "approval_pending"
        case approvalSucceeded = "approval_succeeded"
        case approvalFailed = "approval_failed"
        case revocationPending = "revocation_pending"
        case revocationSucceeded = "revocation_succeeded"
        case revocationFailed = "revocation_failed"
        case canceled
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.CancelHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Request.CancelHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

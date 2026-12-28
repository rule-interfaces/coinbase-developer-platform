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

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disbursements: Disbursements.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Disbursements.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Disbursement
            func get(disbursementId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Disbursement
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/disbursements"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/disbursements"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Disbursements.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Disbursements.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/disbursements"
        \.disbursementId
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var status: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery.Status?
        @Named("sourceAccountId")
        public var sourceAccountId: String?
        @Named("externalReferenceId")
        public var externalReferenceId: String?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            status: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery.Status? = nil,
            sourceAccountId: String? = nil,
            externalReferenceId: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.status = status
            self.sourceAccountId = sourceAccountId
            self.externalReferenceId = externalReferenceId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var source: Coinbase.DeveloperPlatform.TransfersAccount
        public var target: Coinbase.DeveloperPlatform.DisbursementTarget
        public var amount: String
        public var asset: String
        public var reason: String?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("customerDisplay")
        public var customerDisplay: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.Create.CustomerDisplay?
        public var metadata: [String: String]?
        public var compliance: Coinbase.DeveloperPlatform.DisbursementCompliance?

        public init(
            source: Coinbase.DeveloperPlatform.TransfersAccount,
            target: Coinbase.DeveloperPlatform.DisbursementTarget,
            amount: String,
            asset: String,
            reason: String? = nil,
            externalReferenceId: String? = nil,
            customerDisplay: CoinbaseDeveloperPlatformContracts1.Disbursements.Request.Create.CustomerDisplay? = nil,
            metadata: [String: String]? = nil,
            compliance: Coinbase.DeveloperPlatform.DisbursementCompliance? = nil
        ) {
            self.source = source
            self.target = target
            self.amount = amount
            self.asset = asset
            self.reason = reason
            self.externalReferenceId = externalReferenceId
            self.customerDisplay = customerDisplay
            self.metadata = metadata
            self.compliance = compliance
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var disbursements: [Coinbase.DeveloperPlatform.Disbursement]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(disbursements: [Coinbase.DeveloperPlatform.Disbursement], nextPageToken: String? = nil) {
            self.disbursements = disbursements
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pending
        case succeeded
        case failed
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Disbursements.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerDisplay: Hashable, Sendable, JSON.Coded {
        @Named("referenceCode")
        public var referenceCode: String?
        @Named("merchantName")
        public var merchantName: String?

        public init(referenceCode: String? = nil, merchantName: String? = nil) {
            self.referenceCode = referenceCode
            self.merchantName = merchantName
        }
    }
}

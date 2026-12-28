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

extension CoinbaseDeveloperPlatformContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DepositDestinations: DepositDestinations.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.DepositDestinations.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.CreateHeaders,
                _ request: Coinbase.DeveloperPlatform.CreateDepositDestinationRequest
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.DepositDestination
            func get(depositDestinationId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.DepositDestination
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/deposit-destinations"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/deposit-destinations"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.CreateHeaders.self)
        HTTP.Body.json(Coinbase.DeveloperPlatform.CreateDepositDestinationRequest.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/deposit-destinations"
        \.depositDestinationId
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("accountId")
        public var accountId: String?
        public var address: String?
        public var type: String?
        public var network: String?
        public var status: CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery.Status?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(
            accountId: String? = nil,
            address: String? = nil,
            type: String? = nil,
            network: String? = nil,
            status: CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery.Status? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.accountId = accountId
            self.address = address
            self.type = type
            self.network = network
            self.status = status
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("depositDestinations")
        public var depositDestinations: [Coinbase.DeveloperPlatform.DepositDestination]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(depositDestinations: [Coinbase.DeveloperPlatform.DepositDestination], nextPageToken: String? = nil) {
            self.depositDestinations = depositDestinations
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case pending
    }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.DepositDestinations.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

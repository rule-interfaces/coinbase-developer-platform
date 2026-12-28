public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Email
import Email_Form
import Email_JSON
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
    public struct Transfers: Transfers.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Transfers.Reply.List
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts1.Transfers.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Transfer
            func get(transferId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Transfer
            func execute(
                transferId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.Transfers.Request.ExecuteHeaders
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Transfer
            func travelRule(
                transferId: String,
                _ headers: CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRuleHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRule
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.DepositTravelRuleResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Transfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/transfers"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/transfers"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Transfers.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/transfers"
        \.transferId
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Execute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/transfers"
        \.transferId
        "execute"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Transfers.Request.ExecuteHeaders.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.TravelRule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/transfers"
        \.transferId
        "travel-rule"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRuleHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRule.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var status: CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery.Status?
        @Named("accountId")
        public var accountId: String?
        @Named("sourceAccountId")
        public var sourceAccountId: String?
        @Named("targetAccountId")
        public var targetAccountId: String?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedBefore")
        public var updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sourceAsset")
        public var sourceAsset: String?
        @Named("targetAsset")
        public var targetAsset: String?
        @Named("sourceAddress")
        public var sourceAddress: String?
        @Named("targetAddress")
        public var targetAddress: String?
        @Named("targetEmail")
        public var targetEmail: Coder::Coder.Text<Email::Email.Address>?
        @Named("transferId")
        public var transferId: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(
            status: CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery.Status? = nil,
            accountId: String? = nil,
            sourceAccountId: String? = nil,
            targetAccountId: String? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceAsset: String? = nil,
            targetAsset: String? = nil,
            sourceAddress: String? = nil,
            targetAddress: String? = nil,
            targetEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            transferId: String? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.accountId = accountId
            self.sourceAccountId = sourceAccountId
            self.targetAccountId = targetAccountId
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.updatedAfter = updatedAfter
            self.updatedBefore = updatedBefore
            self.sourceAsset = sourceAsset
            self.targetAsset = targetAsset
            self.sourceAddress = sourceAddress
            self.targetAddress = targetAddress
            self.targetEmail = targetEmail
            self.transferId = transferId
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var source: Coinbase.DeveloperPlatform.TransfersAccount
        public var target: Coinbase.DeveloperPlatform.TransferTarget
        public var amount: String
        public var asset: String
        public var execute: Bool
        @Named("amountType")
        public var amountType: CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create.AmountType?
        @Named("validateOnly")
        public var validateOnly: Bool?
        public var metadata: [String: String]?
        @Named("travelRule")
        public var travelRule: Coinbase.DeveloperPlatform.TravelRule?

        @inline(never)
        public init(
            source: Coinbase.DeveloperPlatform.TransfersAccount,
            target: Coinbase.DeveloperPlatform.TransferTarget,
            amount: String,
            asset: String,
            execute: Bool,
            amountType: CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create.AmountType? = nil,
            validateOnly: Bool? = nil,
            metadata: [String: String]? = nil,
            travelRule: Coinbase.DeveloperPlatform.TravelRule? = nil
        ) {
            self.source = source
            self.target = target
            self.amount = amount
            self.asset = asset
            self.execute = execute
            self.amountType = amountType
            self.validateOnly = validateOnly
            self.metadata = metadata
            self.travelRule = travelRule
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request {
    public struct ExecuteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request {
    public struct TravelRuleHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelRule: Hashable, Sendable, JSON.Coded {
        @Named("isSelf")
        public var isSelf: Bool?
        @Named("isIntermediary")
        public var isIntermediary: Bool?
        @Named("attestVerifiedWalletOwnership")
        public var attestVerifiedWalletOwnership: Bool?
        public var originator: Coinbase.DeveloperPlatform.DepositTravelRuleOriginator?
        public var beneficiary: Coinbase.DeveloperPlatform.DepositTravelRuleBeneficiary?

        public init(
            isSelf: Bool? = nil,
            isIntermediary: Bool? = nil,
            attestVerifiedWalletOwnership: Bool? = nil,
            originator: Coinbase.DeveloperPlatform.DepositTravelRuleOriginator? = nil,
            beneficiary: Coinbase.DeveloperPlatform.DepositTravelRuleBeneficiary? = nil
        ) {
            self.isSelf = isSelf
            self.isIntermediary = isIntermediary
            self.attestVerifiedWalletOwnership = attestVerifiedWalletOwnership
            self.originator = originator
            self.beneficiary = beneficiary
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var transfers: [Coinbase.DeveloperPlatform.Transfer]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(transfers: [Coinbase.DeveloperPlatform.Transfer], nextPageToken: String? = nil) {
            self.transfers = transfers
            self.nextPageToken = nextPageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case quoted
        case processing
        case completed
        case failed
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create.AmountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "target": .target
            case "source": .source
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .target: "target"
        case .source: "source"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.Create {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case target
        case source
        case other(String)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.ExecuteHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.ExecuteHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRuleHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.Transfers.Request.TravelRuleHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

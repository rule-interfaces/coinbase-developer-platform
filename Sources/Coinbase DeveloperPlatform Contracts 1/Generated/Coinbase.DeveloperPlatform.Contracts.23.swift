import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.Mandates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approvals: Approvals.Interface, Sendable {
        public protocol Interface {
            var wallet: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Wallet { get }
            func list(
                mandateId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Reply.List
            func get(mandateId: String, approvalId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Approval
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/mandates"
        \.mandateId
        "approvals"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/mandates"
        \.mandateId
        "approvals"
        \.approvalId
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Request {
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

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Approvals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var approvals: [Coinbase.DeveloperPlatform.Approval]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(approvals: [Coinbase.DeveloperPlatform.Approval], nextPageToken: String? = nil) {
            self.approvals = approvals
            self.nextPageToken = nextPageToken
        }
    }
}

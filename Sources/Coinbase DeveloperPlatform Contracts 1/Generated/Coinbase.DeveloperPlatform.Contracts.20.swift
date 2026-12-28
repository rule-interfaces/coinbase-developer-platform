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
    public struct Revocations: Revocations.Interface, Sendable {
        public protocol Interface {
            var wallet: CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Wallet { get }
            func list(
                mandateId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Reply.List
            func get(mandateId: String, revocationId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Revocation
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/mandates"
        \.mandateId
        "revocations"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/mandates"
        \.mandateId
        "revocations"
        \.revocationId
    }
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Request {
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

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Mandates.Revocations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var revocations: [Coinbase.DeveloperPlatform.Revocation]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(revocations: [Coinbase.DeveloperPlatform.Revocation], nextPageToken: String? = nil) {
            self.revocations = revocations
            self.nextPageToken = nextPageToken
        }
    }
}

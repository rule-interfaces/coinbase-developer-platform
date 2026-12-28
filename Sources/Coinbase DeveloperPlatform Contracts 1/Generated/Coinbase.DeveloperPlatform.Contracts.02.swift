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

extension CoinbaseDeveloperPlatformContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balances: Balances.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Reply.List
            func get(accountId: String, asset: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Balance
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Balances: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Balances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/accounts"
        \.accountId
        "balances"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/accounts"
        \.accountId
        "balances"
        \.asset
    }
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Balances {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Request {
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

extension CoinbaseDeveloperPlatformContracts1.Accounts.Balances {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.Accounts.Balances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var balances: [Coinbase.DeveloperPlatform.Balance]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(balances: [Coinbase.DeveloperPlatform.Balance], nextPageToken: String? = nil) {
            self.balances = balances
            self.nextPageToken = nextPageToken
        }
    }
}

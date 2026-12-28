import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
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

extension CoinbaseDeveloperPlatformContracts2.Solana {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TokenBalances: TokenBalances.Interface, Sendable {
        public protocol Interface {
            func list(
                network: String,
                address: String,
                _ query: CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.Reply.List
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/solana/token-balances"
        \.network
        \.address
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.Request {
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

extension CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.TokenBalances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var balances: [Coinbase.DeveloperPlatform.SolanaTokenBalance]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(balances: [Coinbase.DeveloperPlatform.SolanaTokenBalance], nextPageToken: String? = nil) {
            self.balances = balances
            self.nextPageToken = nextPageToken
        }
    }
}

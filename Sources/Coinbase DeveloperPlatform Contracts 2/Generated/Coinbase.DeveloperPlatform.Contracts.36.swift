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

extension CoinbaseDeveloperPlatformContracts2.Lend {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vaults: Vaults.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Reply.List
            func get(vaultId: String) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.Vault
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Vaults: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Lend.Vaults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/lend/vaults"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/lend/vaults"
        \.vaultId
    }
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Vaults {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Request {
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

extension CoinbaseDeveloperPlatformContracts2.Lend.Vaults {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Vaults.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var vaults: [Coinbase.DeveloperPlatform.Vault]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(vaults: [Coinbase.DeveloperPlatform.Vault], nextPageToken: String? = nil) {
            self.vaults = vaults
            self.nextPageToken = nextPageToken
        }
    }
}

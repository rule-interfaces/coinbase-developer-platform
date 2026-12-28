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

extension CoinbaseDeveloperPlatformContracts2.Lend {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Positions: Positions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts2.Lend.Positions.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Lend.Positions.Reply.List
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Positions: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Lend.Positions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/lend/positions"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Lend.Positions.Request.ListQuery.self).minimum(1, "vaultIds") { $0.vaultIds?.elements.count }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Positions {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Positions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var address: String
        @Named("vaultIds")
        public var vaultIds: Coinbase.DeveloperPlatform.Joined<String>?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(address: String, vaultIds: Coinbase.DeveloperPlatform.Joined<String>? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.address = address
            self.vaultIds = vaultIds
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Positions {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Lend.Positions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("lendPositions")
        public var lendPositions: [Coinbase.DeveloperPlatform.LendPosition]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(lendPositions: [Coinbase.DeveloperPlatform.LendPosition], nextPageToken: String? = nil) {
            self.lendPositions = lendPositions
            self.nextPageToken = nextPageToken
        }
    }
}

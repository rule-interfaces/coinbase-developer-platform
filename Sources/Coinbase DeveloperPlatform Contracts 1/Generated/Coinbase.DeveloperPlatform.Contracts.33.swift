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

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BorrowProducts: BorrowProducts.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request.ListQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Reply.List
            func get(
                borrowProductId: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.BorrowProduct
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/embedded-wallet-api/evm/borrow-products"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request.ListQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/embedded-wallet-api/evm/borrow-products"
        \.borrowProductId
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?
        public var network: String?
        public var `protocol`: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(projectId: String? = nil, network: String? = nil, protocol: String? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.projectId = projectId
            self.network = network
            self.`protocol` = `protocol`
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.Evm.BorrowProducts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("borrowProducts")
        public var borrowProducts: [Coinbase.DeveloperPlatform.BorrowProduct]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(borrowProducts: [Coinbase.DeveloperPlatform.BorrowProduct], nextPageToken: String? = nil) {
            self.borrowProducts = borrowProducts
            self.nextPageToken = nextPageToken
        }
    }
}

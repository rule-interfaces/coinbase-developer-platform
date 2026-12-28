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

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(
                address: String,
                _ query: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Reply.Get
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/evm/smart-accounts"
        \.address
        "spend-permissions/list"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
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

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.SpendPermissions.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("spendPermissions")
        public var spendPermissions: [Coinbase.DeveloperPlatform.SpendPermissionResponseObject]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(spendPermissions: [Coinbase.DeveloperPlatform.SpendPermissionResponseObject], nextPageToken: String? = nil) {
            self.spendPermissions = spendPermissions
            self.nextPageToken = nextPageToken
        }
    }
}

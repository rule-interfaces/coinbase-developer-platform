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
import JSON

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserOperations: UserOperations.Interface, Sendable {
        public protocol Interface {
            func get(
                userId: String,
                address: String,
                userOpHash: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations.Request.GetQuery
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EvmUserOperation
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "evm/smart-accounts"
        \.address
        "user-operations"
        \.userOpHash
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations.Request.GetQuery.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.UserOperations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

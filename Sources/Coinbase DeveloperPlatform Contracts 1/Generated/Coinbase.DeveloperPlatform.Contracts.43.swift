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

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Withdraw: Withdraw.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                address: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Request.CreateQuery,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EoaVaultWithdrawResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "evm"
        \.address
        "lend/withdraw"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Request.CreateQuery.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.Lend.Withdraw.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("vaultId")
        public var vaultId: String
        public var amount: String?
        @Named("withdrawAll")
        public var withdrawAll: Bool?
        public var receiver: String?
        @Named("maxSlippageBps")
        public var maxSlippageBps: Int64?
        @Named("walletSecretId")
        public var walletSecretId: String?

        public init(vaultId: String, amount: String? = nil, withdrawAll: Bool? = nil, receiver: String? = nil, maxSlippageBps: Int64? = nil, walletSecretId: String? = nil) {
            self.vaultId = vaultId
            self.amount = amount
            self.withdrawAll = withdrawAll
            self.receiver = receiver
            self.maxSlippageBps = maxSlippageBps
            self.walletSecretId = walletSecretId
        }
    }
}

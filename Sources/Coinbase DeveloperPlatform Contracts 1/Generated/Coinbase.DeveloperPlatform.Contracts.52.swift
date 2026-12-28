public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Withdraw: Withdraw.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                address: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request.CreateQuery,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultWithdrawResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "evm/smart-accounts"
        \.address
        "lend/withdraw"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request.CreateQuery.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Withdraw.Request {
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
        @Named("useCdpPaymaster")
        public var useCdpPaymaster: Bool?
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("paymasterContext")
        public var paymasterContext: JSON?

        public init(
            vaultId: String,
            amount: String? = nil,
            withdrawAll: Bool? = nil,
            receiver: String? = nil,
            maxSlippageBps: Int64? = nil,
            walletSecretId: String? = nil,
            useCdpPaymaster: Bool? = nil,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil
        ) {
            self.vaultId = vaultId
            self.amount = amount
            self.withdrawAll = withdrawAll
            self.receiver = receiver
            self.maxSlippageBps = maxSlippageBps
            self.walletSecretId = walletSecretId
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
        }
    }
}

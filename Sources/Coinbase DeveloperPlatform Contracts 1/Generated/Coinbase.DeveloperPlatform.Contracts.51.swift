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
    public struct Deposit: Deposit.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                address: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.CreateQuery,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultDepositResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "evm/smart-accounts"
        \.address
        "lend/deposit"
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.CreateQuery.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Evm.SmartAccounts.Lend.Deposit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("vaultId")
        public var vaultId: String?
        public var amount: String?
        public var receiver: String?
        @Named("walletSecretId")
        public var walletSecretId: String?
        @Named("useCdpPaymaster")
        public var useCdpPaymaster: Bool?
        @Named("paymasterUrl")
        public var paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("paymasterContext")
        public var paymasterContext: JSON?

        public init(
            vaultId: String? = nil,
            amount: String? = nil,
            receiver: String? = nil,
            walletSecretId: String? = nil,
            useCdpPaymaster: Bool? = nil,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil
        ) {
            self.vaultId = vaultId
            self.amount = amount
            self.receiver = receiver
            self.walletSecretId = walletSecretId
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
        }
    }
}

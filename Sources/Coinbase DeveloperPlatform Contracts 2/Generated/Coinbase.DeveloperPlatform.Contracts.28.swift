public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Withdraw: Withdraw.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.SmartAccountVaultWithdrawResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/smart-accounts"
        \.address
        "lend/withdraw"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request {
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
            useCdpPaymaster: Bool? = nil,
            paymasterUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            paymasterContext: JSON? = nil
        ) {
            self.vaultId = vaultId
            self.amount = amount
            self.withdrawAll = withdrawAll
            self.receiver = receiver
            self.maxSlippageBps = maxSlippageBps
            self.useCdpPaymaster = useCdpPaymaster
            self.paymasterUrl = paymasterUrl
            self.paymasterContext = paymasterContext
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.SmartAccounts.Lend.Withdraw.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import Coinbase_DeveloperPlatform_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Withdraw: Withdraw.Interface, Sendable {
        public protocol Interface {
            func create(
                address: String,
                _ headers: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.EoaVaultWithdrawResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/accounts"
        \.address
        "lend/withdraw"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request {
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

        public init(vaultId: String, amount: String? = nil, withdrawAll: Bool? = nil, receiver: String? = nil, maxSlippageBps: Int64? = nil) {
            self.vaultId = vaultId
            self.amount = amount
            self.withdrawAll = withdrawAll
            self.receiver = receiver
            self.maxSlippageBps = maxSlippageBps
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Lend.Withdraw.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

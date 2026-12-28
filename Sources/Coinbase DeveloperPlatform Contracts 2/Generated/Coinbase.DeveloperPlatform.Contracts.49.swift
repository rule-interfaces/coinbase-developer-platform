import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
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

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transaction: Transaction.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.CreateHeaders,
                _ request: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/solana/accounts/send/transaction"
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.CreateHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create.Network
        public var transaction: String
        @Named("useCdpSponsor")
        public var useCdpSponsor: Bool?

        public init(network: CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create.Network, transaction: String, useCdpSponsor: Bool? = nil) {
            self.network = network
            self.transaction = transaction
            self.useCdpSponsor = useCdpSponsor
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("transactionSignature")
        public var transactionSignature: String

        public init(transactionSignature: String) {
            self.transactionSignature = transactionSignature
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?

        public init(xIdempotencyKey: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "solana": .solana
            case "solana-devnet": .solanaDevnet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .solana: "solana"
        case .solanaDevnet: "solana-devnet"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Accounts.Send.Transaction.Request.Create {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case solanaDevnet
        case other(String)
    }
}

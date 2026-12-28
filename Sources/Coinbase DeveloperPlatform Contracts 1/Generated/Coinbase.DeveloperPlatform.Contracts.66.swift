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

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            var transaction: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Transaction { get }
            func send(
                userId: String,
                address: String,
                asset: String,
                _ query: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendQuery,
                _ headers: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendHeaders,
                _ request: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Reply.Send
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/embedded-wallet-api/end-users"
        \.userId
        "solana"
        \.address
        "send"
        \.asset
        HTTP.Query.form(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendQuery.self)
        HTTP.Header.record(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendHeaders.self)
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send.self)
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct SendQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectID")
        public var projectId: String?

        public init(projectId: String? = nil) {
            self.projectId = projectId
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: String?
        public var xDeveloperAuth: String?

        public init(xIdempotencyKey: String? = nil, xDeveloperAuth: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xDeveloperAuth = xDeveloperAuth
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var amount: String
        public var network: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send.Network
        @Named("createRecipientAta")
        public var createRecipientAta: Bool?
        @Named("walletSecretId")
        public var walletSecretId: String?
        @Named("useCdpSponsor")
        public var useCdpSponsor: Bool?

        public init(
            to: String,
            amount: String,
            network: CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send.Network,
            createRecipientAta: Bool? = nil,
            walletSecretId: String? = nil,
            useCdpSponsor: Bool? = nil
        ) {
            self.to = to
            self.amount = amount
            self.network = network
            self.createRecipientAta = createRecipientAta
            self.walletSecretId = walletSecretId
            self.useCdpSponsor = useCdpSponsor
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        @Named("transactionSignature")
        public var transactionSignature: String

        public init(transactionSignature: String) {
            self.transactionSignature = transactionSignature
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendHeaders {
    public static var names: [String] { ["X-Idempotency-Key", "X-Developer-Auth"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey, xDeveloperAuth: values.xDeveloperAuth)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey, xDeveloperAuth: xDeveloperAuth) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.SendHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: String?
        @Named("X-Developer-Auth")
        public var xDeveloperAuth: String?

        public init(xIdempotencyKey: String? = nil, xDeveloperAuth: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xDeveloperAuth = xDeveloperAuth
        }
    }
}

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send.Network {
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

extension CoinbaseDeveloperPlatformContracts1.EmbeddedWalletApi.EndUsers.Solana.Send.Request.Send {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case solanaDevnet
        case other(String)
    }
}

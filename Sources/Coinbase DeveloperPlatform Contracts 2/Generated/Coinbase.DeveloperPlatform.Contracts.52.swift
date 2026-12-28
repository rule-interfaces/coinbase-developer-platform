import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Solana {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Faucet: Faucet.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/solana/faucet"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var token: CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create.Token

        public init(address: String, token: CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create.Token) {
            self.address = address
            self.token = token
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("transactionSignature")
        public var transactionSignature: String

        public init(transactionSignature: String) {
            self.transactionSignature = transactionSignature
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create.Token {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sol": .sol
            case "usdc": .usdc
            case "cbtusd": .cbtusd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sol: "sol"
        case .usdc: "usdc"
        case .cbtusd: "cbtusd"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Solana.Faucet.Request.Create {
    public enum Token: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sol
        case usdc
        case cbtusd
        case other(String)
    }
}

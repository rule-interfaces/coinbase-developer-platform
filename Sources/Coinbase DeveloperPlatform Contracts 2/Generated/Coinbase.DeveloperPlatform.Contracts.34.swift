import Coder_Macros
public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.Evm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Faucet: Faucet.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create
            ) async throws(Coinbase.DeveloperPlatform.Failure) -> CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Reply.Create
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/evm/faucet"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Network
        public var address: String
        public var token: CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Token

        public init(network: CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Network, address: String, token: CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Token) {
            self.network = network
            self.address = address
            self.token = token
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet {
    public enum Reply {}
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("transactionHash")
        public var transactionHash: String

        public init(transactionHash: String) {
            self.transactionHash = transactionHash
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base-sepolia": .baseSepolia
            case "ethereum-sepolia": .ethereumSepolia
            case "ethereum-hoodi": .ethereumHoodi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baseSepolia: "base-sepolia"
        case .ethereumSepolia: "ethereum-sepolia"
        case .ethereumHoodi: "ethereum-hoodi"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create.Token {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eth": .eth
            case "usdc": .usdc
            case "eurc": .eurc
            case "cbbtc": .cbbtc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eth: "eth"
        case .usdc: "usdc"
        case .eurc: "eurc"
        case .cbbtc: "cbbtc"
        case .other(let value): value
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseSepolia
        case ethereumSepolia
        case ethereumHoodi
        case other(String)
    }
}

extension CoinbaseDeveloperPlatformContracts2.Evm.Faucet.Request.Create {
    public enum Token: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eth
        case usdc
        case eurc
        case cbbtc
        case other(String)
    }
}

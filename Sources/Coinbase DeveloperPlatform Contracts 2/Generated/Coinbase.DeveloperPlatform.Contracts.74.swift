public import Coinbase_DeveloperPlatform_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mcp: Mcp.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create) async throws(Coinbase.DeveloperPlatform.Failure) -> Coinbase.DeveloperPlatform.X402McpResponse
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp: HTTP.Interface {}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/v2/x402/discovery/mcp"
        HTTP.Body.json(CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.self)
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp {
    public enum Request {}
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let jsonrpc: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Jsonrpc
        public var method: String
        public var id: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Id?
        public var params: JSON?

        public init(method: String, id: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Id? = nil, params: JSON? = nil) {
            self.method = method
            self.id = id
            self.params = params
            self.jsonrpc = ._20
        }

        private init(
            jsonrpc: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Jsonrpc,
            method: String,
            id: CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Id?,
            params: JSON?
        ) {
            self.jsonrpc = jsonrpc
            self.method = method
            self.id = id
            self.params = params
        }
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Jsonrpc {
    public var description: String { rawValue }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create.Id {
    public static var coder: Coinbase.DeveloperPlatform.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create {
    public enum Jsonrpc: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _20 = "2.0"
    }
}

extension CoinbaseDeveloperPlatformContracts2.X402.Discovery.Mcp.Request.Create {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

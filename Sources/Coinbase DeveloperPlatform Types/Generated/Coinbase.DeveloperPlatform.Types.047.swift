public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402McpResponse: Hashable, Sendable, JSON.Coded {
        public let jsonrpc: Coinbase.DeveloperPlatform.X402McpResponse.Jsonrpc
        public var id: Coinbase.DeveloperPlatform.X402McpResponse.Id?
        public var result: JSON?
        public var error: Coinbase.DeveloperPlatform.X402McpError?

        public init(id: Coinbase.DeveloperPlatform.X402McpResponse.Id? = nil, result: JSON? = nil, error: Coinbase.DeveloperPlatform.X402McpError? = nil) {
            self.id = id
            self.result = result
            self.error = error
            self.jsonrpc = ._20
        }

        private init(jsonrpc: Coinbase.DeveloperPlatform.X402McpResponse.Jsonrpc, id: Coinbase.DeveloperPlatform.X402McpResponse.Id?, result: JSON?, error: Coinbase.DeveloperPlatform.X402McpError?) {
            self.jsonrpc = jsonrpc
            self.id = id
            self.result = result
            self.error = error
        }
    }
}

extension Coinbase.DeveloperPlatform.X402McpResponse.Jsonrpc {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.X402McpResponse.Id {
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

extension Coinbase.DeveloperPlatform.X402McpResponse {
    public enum Jsonrpc: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _20 = "2.0"
    }
}

extension Coinbase.DeveloperPlatform.X402McpResponse {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

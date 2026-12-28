public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402McpError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var data: JSON?

        public init(code: Int64, message: String, data: JSON? = nil) {
            self.code = code
            self.message = message
            self.data = data
        }
    }
}

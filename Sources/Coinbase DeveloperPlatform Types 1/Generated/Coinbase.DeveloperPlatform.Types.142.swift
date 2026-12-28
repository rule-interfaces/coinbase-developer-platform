public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnchainDataTableSchema: Hashable, Sendable, JSON.Coded {
        public var database: String?
        public var table: String?
        public var columns: [Coinbase.DeveloperPlatform.OnchainDataColumnSchema]?

        public init(database: String? = nil, table: String? = nil, columns: [Coinbase.DeveloperPlatform.OnchainDataColumnSchema]? = nil) {
            self.database = database
            self.table = table
            self.columns = columns
        }
    }
}

public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnchainDataSchemaResponse: Hashable, Sendable, JSON.Coded {
        public var tables: [Coinbase.DeveloperPlatform.OnchainDataTableSchema]?

        public init(tables: [Coinbase.DeveloperPlatform.OnchainDataTableSchema]? = nil) {
            self.tables = tables
        }
    }
}

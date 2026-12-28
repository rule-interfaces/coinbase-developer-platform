import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnchainDataColumnSchema: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var nullable: Bool?
        public var description: String?
        @Named("indexOrder")
        public var indexOrder: Int64?

        public init(name: String? = nil, type: String? = nil, nullable: Bool? = nil, description: String? = nil, indexOrder: Int64? = nil) {
            self.name = name
            self.type = type
            self.nullable = nullable
            self.description = description
            self.indexOrder = indexOrder
        }
    }
}

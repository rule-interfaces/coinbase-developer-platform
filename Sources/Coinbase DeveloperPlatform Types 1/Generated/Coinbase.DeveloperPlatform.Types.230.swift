import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbiParameter: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String?
        @Named("internalType")
        public var internalType: String?
        public var components: [Coinbase.DeveloperPlatform.AbiParameter]?

        public init(type: String, name: String? = nil, internalType: String? = nil, components: [Coinbase.DeveloperPlatform.AbiParameter]? = nil) {
            self.type = type
            self.name = name
            self.internalType = internalType
            self.components = components
        }
    }
}

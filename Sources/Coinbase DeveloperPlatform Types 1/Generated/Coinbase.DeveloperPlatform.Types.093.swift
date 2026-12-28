public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Person: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var address: Coinbase.DeveloperPlatform.PhysicalAddress?

        public init(name: String? = nil, address: Coinbase.DeveloperPlatform.PhysicalAddress? = nil) {
            self.name = name
            self.address = address
        }
    }
}

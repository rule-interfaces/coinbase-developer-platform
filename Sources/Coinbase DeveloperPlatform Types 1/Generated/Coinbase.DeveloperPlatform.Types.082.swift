public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DepositTravelRuleVasp: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var name: String?

        public init(identifier: String? = nil, name: String? = nil) {
            self.identifier = identifier
            self.name = name
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EIP712Message: Hashable, Sendable, JSON.Coded {
        public var domain: Coinbase.DeveloperPlatform.EIP712Domain
        public var types: JSON
        @Named("primaryType")
        public var primaryType: String
        public var message: JSON

        public init(domain: Coinbase.DeveloperPlatform.EIP712Domain, types: JSON, primaryType: String, message: JSON) {
            self.domain = domain
            self.types = types
            self.primaryType = primaryType
            self.message = message
        }
    }
}

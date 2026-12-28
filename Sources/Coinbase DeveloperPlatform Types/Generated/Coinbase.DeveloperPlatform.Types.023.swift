import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402PaymentRequired: Hashable, Sendable, JSON.Coded {
        @Named("x402Version")
        public var x402Version: Int64
        public var accepts: [Coinbase.DeveloperPlatform.X402PaymentRequirements]
        public var resource: Coinbase.DeveloperPlatform.X402ResourceInfo?
        public var error: String?
        public var extensions: JSON?

        public init(
            x402Version: Int64,
            accepts: [Coinbase.DeveloperPlatform.X402PaymentRequirements],
            resource: Coinbase.DeveloperPlatform.X402ResourceInfo? = nil,
            error: String? = nil,
            extensions: JSON? = nil
        ) {
            self.x402Version = x402Version
            self.accepts = accepts
            self.resource = resource
            self.error = error
            self.extensions = extensions
        }
    }
}

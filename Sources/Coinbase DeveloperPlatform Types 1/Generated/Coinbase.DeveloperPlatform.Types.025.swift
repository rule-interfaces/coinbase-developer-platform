import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandatePolicy: Hashable, Sendable, JSON.Coded {
        @Named("maxPerAuthorization")
        public var maxPerAuthorization: String?
        @Named("maxPerPeriod")
        public var maxPerPeriod: Coinbase.DeveloperPlatform.MandatePolicyPeriodCap?
        @Named("minSetupBalance")
        public var minSetupBalance: String?

        public init(maxPerAuthorization: String? = nil, maxPerPeriod: Coinbase.DeveloperPlatform.MandatePolicyPeriodCap? = nil, minSetupBalance: String? = nil) {
            self.maxPerAuthorization = maxPerAuthorization
            self.maxPerPeriod = maxPerPeriod
            self.minSetupBalance = minSetupBalance
        }
    }
}

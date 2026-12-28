import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampLimitUpgradeIdentityFields: Hashable, Sendable, JSON.Coded {
        @Named("ssnLast4")
        public var ssnLast4: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirth?

        public init(ssnLast4: String? = nil, dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirth? = nil) {
            self.ssnLast4 = ssnLast4
            self.dateOfBirth = dateOfBirth
        }
    }
}

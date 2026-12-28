import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelRule: Hashable, Sendable, JSON.Coded {
        @Named("isSelf")
        public var isSelf: Bool?
        @Named("isIntermediary")
        public var isIntermediary: Bool?
        @Named("attestVerifiedWalletOwnership")
        public var attestVerifiedWalletOwnership: Bool?
        public var originator: Coinbase.DeveloperPlatform.TravelRuleOriginator?
        public var beneficiary: Coinbase.DeveloperPlatform.TravelRuleBeneficiary?

        @inline(never)
        public init(
            isSelf: Bool? = nil,
            isIntermediary: Bool? = nil,
            attestVerifiedWalletOwnership: Bool? = nil,
            originator: Coinbase.DeveloperPlatform.TravelRuleOriginator? = nil,
            beneficiary: Coinbase.DeveloperPlatform.TravelRuleBeneficiary? = nil
        ) {
            self.isSelf = isSelf
            self.isIntermediary = isIntermediary
            self.attestVerifiedWalletOwnership = attestVerifiedWalletOwnership
            self.originator = originator
            self.beneficiary = beneficiary
        }
    }
}

import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelRuleOriginator: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var address: Coinbase.DeveloperPlatform.PhysicalAddress?
        @Named("financialInstitution")
        public var financialInstitution: String?
        @Named("financialServiceProvider")
        public var financialServiceProvider: Coinbase.DeveloperPlatform.TravelRuleOriginator.FinancialServiceProvider?
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("virtualAssetServiceProvider")
        public var virtualAssetServiceProvider: Coinbase.DeveloperPlatform.TravelRuleOriginator.VirtualAssetServiceProvider?
        @Named("personalId")
        public var personalId: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirth?

        public init(
            name: String? = nil,
            address: Coinbase.DeveloperPlatform.PhysicalAddress? = nil,
            financialInstitution: String? = nil,
            financialServiceProvider: Coinbase.DeveloperPlatform.TravelRuleOriginator.FinancialServiceProvider? = nil,
            accountNumber: String? = nil,
            virtualAssetServiceProvider: Coinbase.DeveloperPlatform.TravelRuleOriginator.VirtualAssetServiceProvider? = nil,
            personalId: String? = nil,
            dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirth? = nil
        ) {
            self.name = name
            self.address = address
            self.financialInstitution = financialInstitution
            self.financialServiceProvider = financialServiceProvider
            self.accountNumber = accountNumber
            self.virtualAssetServiceProvider = virtualAssetServiceProvider
            self.personalId = personalId
            self.dateOfBirth = dateOfBirth
        }
    }
}

extension Coinbase.DeveloperPlatform.TravelRuleOriginator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialServiceProvider: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var identifier: Coinbase.DeveloperPlatform.FinancialServiceProviderIdentifier?
        public var address: Coinbase.DeveloperPlatform.PhysicalAddress?

        public init(name: String? = nil, identifier: Coinbase.DeveloperPlatform.FinancialServiceProviderIdentifier? = nil, address: Coinbase.DeveloperPlatform.PhysicalAddress? = nil) {
            self.name = name
            self.identifier = identifier
            self.address = address
        }
    }
}

extension Coinbase.DeveloperPlatform.TravelRuleOriginator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirtualAssetServiceProvider: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var name: String?
        public var address: Coinbase.DeveloperPlatform.PhysicalAddress?

        public init(identifier: String? = nil, name: String? = nil, address: Coinbase.DeveloperPlatform.PhysicalAddress? = nil) {
            self.identifier = identifier
            self.name = name
            self.address = address
        }
    }
}

import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelRuleBeneficiary: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var address: Coinbase.DeveloperPlatform.PhysicalAddress?
        @Named("financialInstitution")
        public var financialInstitution: String?
        @Named("financialServiceProvider")
        public var financialServiceProvider: Coinbase.DeveloperPlatform.TravelRuleBeneficiary.FinancialServiceProvider?
        @Named("walletType")
        public var walletType: Coinbase.DeveloperPlatform.TravelRuleBeneficiary.WalletType?

        public init(
            name: String? = nil,
            address: Coinbase.DeveloperPlatform.PhysicalAddress? = nil,
            financialInstitution: String? = nil,
            financialServiceProvider: Coinbase.DeveloperPlatform.TravelRuleBeneficiary.FinancialServiceProvider? = nil,
            walletType: Coinbase.DeveloperPlatform.TravelRuleBeneficiary.WalletType? = nil
        ) {
            self.name = name
            self.address = address
            self.financialInstitution = financialInstitution
            self.financialServiceProvider = financialServiceProvider
            self.walletType = walletType
        }
    }
}

extension Coinbase.DeveloperPlatform.TravelRuleBeneficiary.WalletType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custodial": .custodial
            case "self_custody": .selfCustody
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custodial: "custodial"
        case .selfCustody: "self_custody"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.TravelRuleBeneficiary {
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

extension Coinbase.DeveloperPlatform.TravelRuleBeneficiary {
    public enum WalletType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custodial
        case selfCustody
        case other(String)
    }
}

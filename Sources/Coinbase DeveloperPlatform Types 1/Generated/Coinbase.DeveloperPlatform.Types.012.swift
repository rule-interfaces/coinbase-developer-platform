import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DepositTravelRuleOriginator: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String?
        public var name: String?
        public var address: Coinbase.DeveloperPlatform.PhysicalAddress?
        @Named("financialInstitution")
        public var financialInstitution: String?
        @Named("virtualAssetServiceProvider")
        public var virtualAssetServiceProvider: Coinbase.DeveloperPlatform.DepositTravelRuleVasp?
        @Named("financialServiceProvider")
        public var financialServiceProvider: Coinbase.DeveloperPlatform.DepositTravelRuleOriginator.FinancialServiceProvider?
        @Named("personalId")
        public var personalId: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirth?
        @Named("walletType")
        public var walletType: Coinbase.DeveloperPlatform.DepositTravelRuleOriginator.WalletType?

        public init(
            accountNumber: String? = nil,
            name: String? = nil,
            address: Coinbase.DeveloperPlatform.PhysicalAddress? = nil,
            financialInstitution: String? = nil,
            virtualAssetServiceProvider: Coinbase.DeveloperPlatform.DepositTravelRuleVasp? = nil,
            financialServiceProvider: Coinbase.DeveloperPlatform.DepositTravelRuleOriginator.FinancialServiceProvider? = nil,
            personalId: String? = nil,
            dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirth? = nil,
            walletType: Coinbase.DeveloperPlatform.DepositTravelRuleOriginator.WalletType? = nil
        ) {
            self.accountNumber = accountNumber
            self.name = name
            self.address = address
            self.financialInstitution = financialInstitution
            self.virtualAssetServiceProvider = virtualAssetServiceProvider
            self.financialServiceProvider = financialServiceProvider
            self.personalId = personalId
            self.dateOfBirth = dateOfBirth
            self.walletType = walletType
        }
    }
}

extension Coinbase.DeveloperPlatform.DepositTravelRuleOriginator.WalletType {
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

extension Coinbase.DeveloperPlatform.DepositTravelRuleOriginator {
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

extension Coinbase.DeveloperPlatform.DepositTravelRuleOriginator {
    public enum WalletType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custodial
        case selfCustody
        case other(String)
    }
}

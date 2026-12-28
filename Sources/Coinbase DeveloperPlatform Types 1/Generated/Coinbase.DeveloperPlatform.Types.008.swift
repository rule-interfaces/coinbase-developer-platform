public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndividualInput: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var address: Coinbase.DeveloperPlatform.CustomerAddress?
        @Named("ssnLast4")
        public var ssnLast4: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirthLenient?
        @Named("fullSsn")
        public var fullSsn: String?
        public var citizenship: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("purposeOfAccount")
        public var purposeOfAccount: Coinbase.DeveloperPlatform.IndividualInput.PurposeOfAccount?
        @Named("sourceOfFunds")
        public var sourceOfFunds: Coinbase.DeveloperPlatform.IndividualInput.SourceOfFunds?
        @Named("employmentStatus")
        public var employmentStatus: Coinbase.DeveloperPlatform.IndividualInput.EmploymentStatus?
        public var occupation: Coinbase.DeveloperPlatform.IndividualInput.Occupation?
        @Named("expectedVolume")
        public var expectedVolume: Coinbase.DeveloperPlatform.IndividualInput.ExpectedVolume?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            address: Coinbase.DeveloperPlatform.CustomerAddress? = nil,
            ssnLast4: String? = nil,
            dateOfBirth: Coinbase.DeveloperPlatform.DateOfBirthLenient? = nil,
            fullSsn: String? = nil,
            citizenship: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phoneNumber: String? = nil,
            purposeOfAccount: Coinbase.DeveloperPlatform.IndividualInput.PurposeOfAccount? = nil,
            sourceOfFunds: Coinbase.DeveloperPlatform.IndividualInput.SourceOfFunds? = nil,
            employmentStatus: Coinbase.DeveloperPlatform.IndividualInput.EmploymentStatus? = nil,
            occupation: Coinbase.DeveloperPlatform.IndividualInput.Occupation? = nil,
            expectedVolume: Coinbase.DeveloperPlatform.IndividualInput.ExpectedVolume? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.address = address
            self.ssnLast4 = ssnLast4
            self.dateOfBirth = dateOfBirth
            self.fullSsn = fullSsn
            self.citizenship = citizenship
            self.email = email
            self.phoneNumber = phoneNumber
            self.purposeOfAccount = purposeOfAccount
            self.sourceOfFunds = sourceOfFunds
            self.employmentStatus = employmentStatus
            self.occupation = occupation
            self.expectedVolume = expectedVolume
        }
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput.PurposeOfAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "investing": .investing
            case "long_term_investment": .longTermInvestment
            case "short_term_investment": .shortTermInvestment
            case "trading": .trading
            case "trading_on_coinbase": .tradingOnCoinbase
            case "trading_on_other_exchanges": .tradingOnOtherExchanges
            case "day_trading": .dayTrading
            case "arbitrage_trading": .arbitrageTrading
            case "online_purchases": .onlinePurchases
            case "online_payments": .onlinePayments
            case "payments_or_gifts": .paymentsOrGifts
            case "payments_to_friends": .paymentsToFriends
            case "transfer_crypto": .transferCrypto
            case "investing_on_other_exchanges": .investingOnOtherExchanges
            case "business": .business
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .investing: "investing"
        case .longTermInvestment: "long_term_investment"
        case .shortTermInvestment: "short_term_investment"
        case .trading: "trading"
        case .tradingOnCoinbase: "trading_on_coinbase"
        case .tradingOnOtherExchanges: "trading_on_other_exchanges"
        case .dayTrading: "day_trading"
        case .arbitrageTrading: "arbitrage_trading"
        case .onlinePurchases: "online_purchases"
        case .onlinePayments: "online_payments"
        case .paymentsOrGifts: "payments_or_gifts"
        case .paymentsToFriends: "payments_to_friends"
        case .transferCrypto: "transfer_crypto"
        case .investingOnOtherExchanges: "investing_on_other_exchanges"
        case .business: "business"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput.SourceOfFunds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "salary": .salary
            case "employment_business_income": .employmentBusinessIncome
            case "investments": .investments
            case "savings": .savings
            case "pension": .pension
            case "business_earnings": .businessEarnings
            case "crypto_assets": .cryptoAssets
            case "inheritance": .inheritance
            case "sale_of_assets": .saleOfAssets
            case "sale_of_company_shares_or_dividends": .saleOfCompanySharesOrDividends
            case "sale_of_property": .saleOfProperty
            case "sale_of_other_assets": .saleOfOtherAssets
            case "credit_or_loan": .creditOrLoan
            case "government_benefits_or_credits": .governmentBenefitsOrCredits
            case "legal_settlement": .legalSettlement
            case "family_or_third_party": .familyOrThirdParty
            case "lottery_or_gambling": .lotteryOrGambling
            case "crypto_mining": .cryptoMining
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .salary: "salary"
        case .employmentBusinessIncome: "employment_business_income"
        case .investments: "investments"
        case .savings: "savings"
        case .pension: "pension"
        case .businessEarnings: "business_earnings"
        case .cryptoAssets: "crypto_assets"
        case .inheritance: "inheritance"
        case .saleOfAssets: "sale_of_assets"
        case .saleOfCompanySharesOrDividends: "sale_of_company_shares_or_dividends"
        case .saleOfProperty: "sale_of_property"
        case .saleOfOtherAssets: "sale_of_other_assets"
        case .creditOrLoan: "credit_or_loan"
        case .governmentBenefitsOrCredits: "government_benefits_or_credits"
        case .legalSettlement: "legal_settlement"
        case .familyOrThirdParty: "family_or_third_party"
        case .lotteryOrGambling: "lottery_or_gambling"
        case .cryptoMining: "crypto_mining"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput.EmploymentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "employed_fulltime": .employedFulltime
            case "employed_parttime": .employedParttime
            case "self_employed": .selfEmployed
            case "employed_government_official": .employedGovernmentOfficial
            case "employed_company_officer_or_board_member": .employedCompanyOfficerOrBoardMember
            case "employed_crypto_related_business": .employedCryptoRelatedBusiness
            case "personal_trader_or_angel_investor": .personalTraderOrAngelInvestor
            case "crypto_miner": .cryptoMiner
            case "student": .student
            case "retired": .retired
            case "homemaker": .homemaker
            case "unemployed": .unemployed
            case "dependent": .dependent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .employedFulltime: "employed_fulltime"
        case .employedParttime: "employed_parttime"
        case .selfEmployed: "self_employed"
        case .employedGovernmentOfficial: "employed_government_official"
        case .employedCompanyOfficerOrBoardMember: "employed_company_officer_or_board_member"
        case .employedCryptoRelatedBusiness: "employed_crypto_related_business"
        case .personalTraderOrAngelInvestor: "personal_trader_or_angel_investor"
        case .cryptoMiner: "crypto_miner"
        case .student: "student"
        case .retired: "retired"
        case .homemaker: "homemaker"
        case .unemployed: "unemployed"
        case .dependent: "dependent"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput.Occupation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agriculture": .agriculture
            case "arts_and_media": .artsAndMedia
            case "casinos_and_gaming": .casinosAndGaming
            case "construction": .construction
            case "cryptocurrency": .cryptocurrency
            case "defense": .defense
            case "education": .education
            case "energy_oil_and_gas": .energyOilAndGas
            case "energy_other": .energyOther
            case "entertainment": .entertainment
            case "finance": .finance
            case "financial_services_non_crypto": .financialServicesNonCrypto
            case "fintech_non_crypto_software_development": .fintechNonCryptoSoftwareDevelopment
            case "fintech_non_crypto_internet_only_financial_institution": .fintechNonCryptoInternetOnlyFinancialInstitution
            case "fintech_non_crypto_other": .fintechNonCryptoOther
            case "food_and_hospitality": .foodAndHospitality
            case "government": .government
            case "health_and_fitness": .healthAndFitness
            case "healthcare": .healthcare
            case "healthcare_other": .healthcareOther
            case "healthcare_pharmaceuticals": .healthcarePharmaceuticals
            case "mining": .mining
            case "mining_crypto": .miningCrypto
            case "non_profit_and_charity": .nonProfitAndCharity
            case "pharma_industry": .pharmaIndustry
            case "politics": .politics
            case "professional_services": .professionalServices
            case "property_and_construction_building_work": .propertyAndConstructionBuildingWork
            case "property_and_construction_commercial_and_management": .propertyAndConstructionCommercialAndManagement
            case "property_and_construction_design": .propertyAndConstructionDesign
            case "real_estate": .realEstate
            case "retail_fashion": .retailFashion
            case "retail_food_and_beverage": .retailFoodAndBeverage
            case "retail_jewelry_and_antiques": .retailJewelryAndAntiques
            case "retail_other": .retailOther
            case "retail_pharmacy": .retailPharmacy
            case "technology": .technology
            case "technology_and_it": .technologyAndIt
            case "transportation": .transportation
            case "all_other_industries_and_services": .allOtherIndustriesAndServices
            case "dependent_student_unemployed": .dependentStudentUnemployed
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agriculture: "agriculture"
        case .artsAndMedia: "arts_and_media"
        case .casinosAndGaming: "casinos_and_gaming"
        case .construction: "construction"
        case .cryptocurrency: "cryptocurrency"
        case .defense: "defense"
        case .education: "education"
        case .energyOilAndGas: "energy_oil_and_gas"
        case .energyOther: "energy_other"
        case .entertainment: "entertainment"
        case .finance: "finance"
        case .financialServicesNonCrypto: "financial_services_non_crypto"
        case .fintechNonCryptoSoftwareDevelopment: "fintech_non_crypto_software_development"
        case .fintechNonCryptoInternetOnlyFinancialInstitution: "fintech_non_crypto_internet_only_financial_institution"
        case .fintechNonCryptoOther: "fintech_non_crypto_other"
        case .foodAndHospitality: "food_and_hospitality"
        case .government: "government"
        case .healthAndFitness: "health_and_fitness"
        case .healthcare: "healthcare"
        case .healthcareOther: "healthcare_other"
        case .healthcarePharmaceuticals: "healthcare_pharmaceuticals"
        case .mining: "mining"
        case .miningCrypto: "mining_crypto"
        case .nonProfitAndCharity: "non_profit_and_charity"
        case .pharmaIndustry: "pharma_industry"
        case .politics: "politics"
        case .professionalServices: "professional_services"
        case .propertyAndConstructionBuildingWork: "property_and_construction_building_work"
        case .propertyAndConstructionCommercialAndManagement: "property_and_construction_commercial_and_management"
        case .propertyAndConstructionDesign: "property_and_construction_design"
        case .realEstate: "real_estate"
        case .retailFashion: "retail_fashion"
        case .retailFoodAndBeverage: "retail_food_and_beverage"
        case .retailJewelryAndAntiques: "retail_jewelry_and_antiques"
        case .retailOther: "retail_other"
        case .retailPharmacy: "retail_pharmacy"
        case .technology: "technology"
        case .technologyAndIt: "technology_and_it"
        case .transportation: "transportation"
        case .allOtherIndustriesAndServices: "all_other_industries_and_services"
        case .dependentStudentUnemployed: "dependent_student_unemployed"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput.ExpectedVolume {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "under_1k": .under1K
            case "1k_to_10k": ._1KTo10K
            case "10k_to_100k": ._10KTo100K
            case "100k_to_250k": ._100KTo250K
            case "250k_to_750k": ._250KTo750K
            case "750k_to_1_5m": ._750KTo15M
            case "1_5m_plus": ._15MPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .under1K: "under_1k"
        case ._1KTo10K: "1k_to_10k"
        case ._10KTo100K: "10k_to_100k"
        case ._100KTo250K: "100k_to_250k"
        case ._250KTo750K: "250k_to_750k"
        case ._750KTo15M: "750k_to_1_5m"
        case ._15MPlus: "1_5m_plus"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput {
    public enum PurposeOfAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investing
        case longTermInvestment
        case shortTermInvestment
        case trading
        case tradingOnCoinbase
        case tradingOnOtherExchanges
        case dayTrading
        case arbitrageTrading
        case onlinePurchases
        case onlinePayments
        case paymentsOrGifts
        case paymentsToFriends
        case transferCrypto
        case investingOnOtherExchanges
        case business
        case other
        case otherValue(String)
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput {
    public enum SourceOfFunds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case salary
        case employmentBusinessIncome
        case investments
        case savings
        case pension
        case businessEarnings
        case cryptoAssets
        case inheritance
        case saleOfAssets
        case saleOfCompanySharesOrDividends
        case saleOfProperty
        case saleOfOtherAssets
        case creditOrLoan
        case governmentBenefitsOrCredits
        case legalSettlement
        case familyOrThirdParty
        case lotteryOrGambling
        case cryptoMining
        case other
        case otherValue(String)
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput {
    public enum EmploymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case employedFulltime
        case employedParttime
        case selfEmployed
        case employedGovernmentOfficial
        case employedCompanyOfficerOrBoardMember
        case employedCryptoRelatedBusiness
        case personalTraderOrAngelInvestor
        case cryptoMiner
        case student
        case retired
        case homemaker
        case unemployed
        case dependent
        case other(String)
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput {
    public enum Occupation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agriculture
        case artsAndMedia
        case casinosAndGaming
        case construction
        case cryptocurrency
        case defense
        case education
        case energyOilAndGas
        case energyOther
        case entertainment
        case finance
        case financialServicesNonCrypto
        case fintechNonCryptoSoftwareDevelopment
        case fintechNonCryptoInternetOnlyFinancialInstitution
        case fintechNonCryptoOther
        case foodAndHospitality
        case government
        case healthAndFitness
        case healthcare
        case healthcareOther
        case healthcarePharmaceuticals
        case mining
        case miningCrypto
        case nonProfitAndCharity
        case pharmaIndustry
        case politics
        case professionalServices
        case propertyAndConstructionBuildingWork
        case propertyAndConstructionCommercialAndManagement
        case propertyAndConstructionDesign
        case realEstate
        case retailFashion
        case retailFoodAndBeverage
        case retailJewelryAndAntiques
        case retailOther
        case retailPharmacy
        case technology
        case technologyAndIt
        case transportation
        case allOtherIndustriesAndServices
        case dependentStudentUnemployed
        case other
        case otherValue(String)
    }
}

extension Coinbase.DeveloperPlatform.IndividualInput {
    public enum ExpectedVolume: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case under1K
        case _1KTo10K
        case _10KTo100K
        case _100KTo250K
        case _250KTo750K
        case _750KTo15M
        case _15MPlus
        case other(String)
    }
}

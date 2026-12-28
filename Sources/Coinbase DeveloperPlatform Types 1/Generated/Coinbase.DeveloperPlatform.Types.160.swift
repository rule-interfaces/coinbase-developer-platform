import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchDepositSource: Hashable, Sendable, JSON.Coded {
        public var currency: String
        @Named("companyName")
        public var companyName: String
        @Named("companyEntryDescription")
        public var companyEntryDescription: String
        @Named("individualIdentificationNumber")
        public var individualIdentificationNumber: String?

        public init(currency: String, companyName: String, companyEntryDescription: String, individualIdentificationNumber: String? = nil) {
            self.currency = currency
            self.companyName = companyName
            self.companyEntryDescription = companyEntryDescription
            self.individualIdentificationNumber = individualIdentificationNumber
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FedwireDepositSource: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var omad: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("originatorName")
        public var originatorName: String
        @Named("originatorToBeneficiary")
        public var originatorToBeneficiary: [String]?

        public init(currency: String, omad: String, accountNumber: String, originatorName: String, originatorToBeneficiary: [String]? = nil) {
            self.currency = currency
            self.omad = omad
            self.accountNumber = accountNumber
            self.originatorName = originatorName
            self.originatorToBeneficiary = originatorToBeneficiary
        }
    }
}

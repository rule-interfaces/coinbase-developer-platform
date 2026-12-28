import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwiftDetails: Hashable, Sendable, JSON.Coded {
        public var asset: String
        @Named("bankName")
        public var bankName: String
        @Named("accountLast4")
        public var accountLast4: String
        public var bic: String
        @Named("ibanLast4")
        public var ibanLast4: String?

        public init(asset: String, bankName: String, accountLast4: String, bic: String, ibanLast4: String? = nil) {
            self.asset = asset
            self.bankName = bankName
            self.accountLast4 = accountLast4
            self.bic = bic
            self.ibanLast4 = ibanLast4
        }
    }
}

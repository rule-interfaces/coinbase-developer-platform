import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDetails: Hashable, Sendable, JSON.Coded {
        public var asset: String
        @Named("bankName")
        public var bankName: String
        @Named("ibanLast4")
        public var ibanLast4: String
        public var bic: String

        public init(asset: String, bankName: String, ibanLast4: String, bic: String) {
            self.asset = asset
            self.bankName = bankName
            self.ibanLast4 = ibanLast4
            self.bic = bic
        }
    }
}

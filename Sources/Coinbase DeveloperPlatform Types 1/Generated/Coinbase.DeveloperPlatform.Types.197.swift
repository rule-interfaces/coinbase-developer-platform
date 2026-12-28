import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FedwireDetails: Hashable, Sendable, JSON.Coded {
        public var asset: String
        @Named("bankName")
        public var bankName: String
        @Named("accountLast4")
        public var accountLast4: String
        @Named("routingNumber")
        public var routingNumber: String

        public init(asset: String, bankName: String, accountLast4: String, routingNumber: String) {
            self.asset = asset
            self.bankName = bankName
            self.accountLast4 = accountLast4
            self.routingNumber = routingNumber
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerDisplay: Hashable, Sendable, JSON.Coded {
        @Named("merchantName")
        public var merchantName: String?
        @Named("displayAmount")
        public var displayAmount: Coinbase.DeveloperPlatform.CustomerDisplay.DisplayAmount?
        @Named("orderCode")
        public var orderCode: String?

        public init(merchantName: String? = nil, displayAmount: Coinbase.DeveloperPlatform.CustomerDisplay.DisplayAmount? = nil, orderCode: String? = nil) {
            self.merchantName = merchantName
            self.displayAmount = displayAmount
            self.orderCode = orderCode
        }
    }
}

extension Coinbase.DeveloperPlatform.CustomerDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayAmount: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var currency: String

        public init(amount: String, currency: String) {
            self.amount = amount
            self.currency = currency
        }
    }
}

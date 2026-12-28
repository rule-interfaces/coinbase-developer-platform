import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnrampQuote: Hashable, Sendable, JSON.Coded {
        @Named("paymentTotal")
        public var paymentTotal: String
        @Named("paymentSubtotal")
        public var paymentSubtotal: String
        @Named("paymentCurrency")
        public var paymentCurrency: String
        @Named("purchaseAmount")
        public var purchaseAmount: String
        @Named("purchaseCurrency")
        public var purchaseCurrency: String
        @Named("destinationNetwork")
        public var destinationNetwork: String
        public var fees: [Coinbase.DeveloperPlatform.OnrampOrderFee]
        @Named("exchangeRate")
        public var exchangeRate: String

        public init(
            paymentTotal: String,
            paymentSubtotal: String,
            paymentCurrency: String,
            purchaseAmount: String,
            purchaseCurrency: String,
            destinationNetwork: String,
            fees: [Coinbase.DeveloperPlatform.OnrampOrderFee],
            exchangeRate: String
        ) {
            self.paymentTotal = paymentTotal
            self.paymentSubtotal = paymentSubtotal
            self.paymentCurrency = paymentCurrency
            self.purchaseAmount = purchaseAmount
            self.purchaseCurrency = purchaseCurrency
            self.destinationNetwork = destinationNetwork
            self.fees = fees
            self.exchangeRate = exchangeRate
        }
    }
}

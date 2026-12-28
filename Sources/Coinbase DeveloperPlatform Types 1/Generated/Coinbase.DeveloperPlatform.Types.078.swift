import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        @Named("paymentMethodId")
        public var paymentMethodId: String
        public var asset: String

        public init(paymentMethodId: String, asset: String) {
            self.paymentMethodId = paymentMethodId
            self.asset = asset
        }
    }
}

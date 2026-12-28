import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpCustomerDisplay: Hashable, Sendable, JSON.Coded {
        @Named("merchantName")
        public var merchantName: String

        public init(merchantName: String) {
            self.merchantName = merchantName
        }
    }
}

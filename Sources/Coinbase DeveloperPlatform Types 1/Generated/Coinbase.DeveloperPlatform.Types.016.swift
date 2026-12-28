import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationCustomerDisplay: Hashable, Sendable, JSON.Coded {
        @Named("referenceCode")
        public var referenceCode: String?

        public init(referenceCode: String? = nil) {
            self.referenceCode = referenceCode
        }
    }
}

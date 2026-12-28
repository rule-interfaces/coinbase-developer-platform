import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmCall: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var value: String
        public var data: String
        @Named("overrideGasLimit")
        public var overrideGasLimit: String?

        public init(to: String, value: String, data: String, overrideGasLimit: String? = nil) {
            self.to = to
            self.value = value
            self.data = data
            self.overrideGasLimit = overrideGasLimit
        }
    }
}

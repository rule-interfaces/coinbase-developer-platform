public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletMandateRevocationOptionsResponse: Hashable, Sendable, JSON.Coded {
        public var options: [Coinbase.DeveloperPlatform.WalletMandateRevocationOption]

        public init(options: [Coinbase.DeveloperPlatform.WalletMandateRevocationOption]) {
            self.options = options
        }
    }
}

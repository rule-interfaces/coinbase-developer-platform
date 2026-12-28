import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletAuthorizationOptionsResponse: Hashable, Sendable, JSON.Coded {
        public var options: [Coinbase.DeveloperPlatform.WalletAuthorizationOption]
        @Named("ineligibleAddresses")
        public var ineligibleAddresses: [Coinbase.DeveloperPlatform.IneligibleWalletAuthorizationAddress]

        public init(options: [Coinbase.DeveloperPlatform.WalletAuthorizationOption], ineligibleAddresses: [Coinbase.DeveloperPlatform.IneligibleWalletAuthorizationAddress]) {
            self.options = options
            self.ineligibleAddresses = ineligibleAddresses
        }
    }
}

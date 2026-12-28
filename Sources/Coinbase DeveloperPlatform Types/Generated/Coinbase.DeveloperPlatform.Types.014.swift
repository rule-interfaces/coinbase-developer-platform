import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletMandateApprovalOptionsResponse: Hashable, Sendable, JSON.Coded {
        public var options: [Coinbase.DeveloperPlatform.WalletMandateApprovalOption]
        @Named("ineligibleAddresses")
        public var ineligibleAddresses: [Coinbase.DeveloperPlatform.IneligibleWalletMandateApprovalAddresses]

        public init(options: [Coinbase.DeveloperPlatform.WalletMandateApprovalOption], ineligibleAddresses: [Coinbase.DeveloperPlatform.IneligibleWalletMandateApprovalAddresses]) {
            self.options = options
            self.ineligibleAddresses = ineligibleAddresses
        }
    }
}

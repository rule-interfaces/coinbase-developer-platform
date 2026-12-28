import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletMandateApprovalOption: Hashable, Sendable, JSON.Coded {
        @Named("optionId")
        public var optionId: String
        public var source: Coinbase.DeveloperPlatform.MandateSourceWallet
        public var payloads: [Coinbase.DeveloperPlatform.ApprovalPayload]

        public init(optionId: String, source: Coinbase.DeveloperPlatform.MandateSourceWallet, payloads: [Coinbase.DeveloperPlatform.ApprovalPayload]) {
            self.optionId = optionId
            self.source = source
            self.payloads = payloads
        }
    }
}

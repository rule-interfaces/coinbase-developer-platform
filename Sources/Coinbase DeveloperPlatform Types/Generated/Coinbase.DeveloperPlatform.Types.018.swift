import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisbursementCompliance: Hashable, Sendable, JSON.Coded {
        @Named("requesterIpAddress")
        public var requesterIpAddress: String?
        public var recipient: Coinbase.DeveloperPlatform.Person?

        public init(requesterIpAddress: String? = nil, recipient: Coinbase.DeveloperPlatform.Person? = nil) {
            self.requesterIpAddress = requesterIpAddress
            self.recipient = recipient
        }
    }
}

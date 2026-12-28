import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compliance: Hashable, Sendable, JSON.Coded {
        @Named("requesterIpAddress")
        public var requesterIpAddress: String?

        public init(requesterIpAddress: String? = nil) {
            self.requesterIpAddress = requesterIpAddress
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTokenAddressesResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountAddress")
        public var accountAddress: String?
        @Named("tokenAddresses")
        public var tokenAddresses: [String]?
        @Named("totalCount")
        public var totalCount: Int64?

        public init(accountAddress: String? = nil, tokenAddresses: [String]? = nil, totalCount: Int64? = nil) {
            self.accountAddress = accountAddress
            self.tokenAddresses = tokenAddresses
            self.totalCount = totalCount
        }
    }
}

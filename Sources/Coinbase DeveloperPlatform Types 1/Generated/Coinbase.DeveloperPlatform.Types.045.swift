import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartAccountVaultRedeemFeesResponse: Hashable, Sendable, JSON.Coded {
        @Named("userOpHash")
        public var userOpHash: String

        public init(userOpHash: String) {
            self.userOpHash = userOpHash
        }
    }
}

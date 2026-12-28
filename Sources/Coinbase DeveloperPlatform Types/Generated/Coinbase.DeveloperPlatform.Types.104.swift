public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwapPermit2Approval: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var eip712: Coinbase.DeveloperPlatform.EIP712Message

        public init(hash: String, eip712: Coinbase.DeveloperPlatform.EIP712Message) {
            self.hash = hash
            self.eip712 = eip712
        }
    }
}

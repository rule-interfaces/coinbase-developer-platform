import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EIP712Domain: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var version: String?
        @Named("chainId")
        public var chainId: Int64?
        @Named("verifyingContract")
        public var verifyingContract: String?
        public var salt: String?

        public init(name: String? = nil, version: String? = nil, chainId: Int64? = nil, verifyingContract: String? = nil, salt: String? = nil) {
            self.name = name
            self.version = version
            self.chainId = chainId
            self.verifyingContract = verifyingContract
            self.salt = salt
        }
    }
}

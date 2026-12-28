import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolanaToken: Hashable, Sendable, JSON.Coded {
        @Named("mintAddress")
        public var mintAddress: String
        public var symbol: String?
        public var name: String?

        public init(mintAddress: String, symbol: String? = nil, name: String? = nil) {
            self.mintAddress = mintAddress
            self.symbol = symbol
            self.name = name
        }
    }
}

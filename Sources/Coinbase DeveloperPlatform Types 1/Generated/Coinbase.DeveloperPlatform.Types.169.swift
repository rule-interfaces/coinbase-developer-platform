import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MorphoBlueMarketParams: Hashable, Sendable, JSON.Coded {
        @Named("onchainMarketId")
        public var onchainMarketId: String
        @Named("loanToken")
        public var loanToken: Coinbase.DeveloperPlatform.BorrowProductToken
        @Named("collateralToken")
        public var collateralToken: Coinbase.DeveloperPlatform.BorrowProductToken
        @Named("oracleAddress")
        public var oracleAddress: String
        @Named("interestRateModelAddress")
        public var interestRateModelAddress: String
        @Named("lltvBps")
        public var lltvBps: Int64

        public init(
            onchainMarketId: String,
            loanToken: Coinbase.DeveloperPlatform.BorrowProductToken,
            collateralToken: Coinbase.DeveloperPlatform.BorrowProductToken,
            oracleAddress: String,
            interestRateModelAddress: String,
            lltvBps: Int64
        ) {
            self.onchainMarketId = onchainMarketId
            self.loanToken = loanToken
            self.collateralToken = collateralToken
            self.oracleAddress = oracleAddress
            self.interestRateModelAddress = interestRateModelAddress
            self.lltvBps = lltvBps
        }
    }
}

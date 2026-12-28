import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSwapPriceResponse: Hashable, Sendable, JSON.Coded {
        @Named("blockNumber")
        public var blockNumber: String
        @Named("toAmount")
        public var toAmount: String
        @Named("toToken")
        public var toToken: String
        public var fees: Coinbase.DeveloperPlatform.GetSwapPriceResponse.Fees
        public var issues: Coinbase.DeveloperPlatform.GetSwapPriceResponse.Issues
        @Named("liquidityAvailable")
        public var liquidityAvailable: Bool
        @Named("minToAmount")
        public var minToAmount: String
        @Named("fromAmount")
        public var fromAmount: String
        @Named("fromToken")
        public var fromToken: String
        @Named("gasPrice")
        public var gasPrice: String
        public var gas: String?

        public init(
            blockNumber: String,
            toAmount: String,
            toToken: String,
            fees: Coinbase.DeveloperPlatform.GetSwapPriceResponse.Fees,
            issues: Coinbase.DeveloperPlatform.GetSwapPriceResponse.Issues,
            liquidityAvailable: Bool,
            minToAmount: String,
            fromAmount: String,
            fromToken: String,
            gasPrice: String,
            gas: String? = nil
        ) {
            self.blockNumber = blockNumber
            self.toAmount = toAmount
            self.toToken = toToken
            self.fees = fees
            self.issues = issues
            self.liquidityAvailable = liquidityAvailable
            self.minToAmount = minToAmount
            self.fromAmount = fromAmount
            self.fromToken = fromToken
            self.gasPrice = gasPrice
            self.gas = gas
        }
    }
}

extension Coinbase.DeveloperPlatform.GetSwapPriceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fees: Hashable, Sendable, JSON.Coded {
        @Named("gasFee")
        public var gasFee: Coinbase.DeveloperPlatform.TokenFee?
        @Named("protocolFee")
        public var protocolFee: Coinbase.DeveloperPlatform.TokenFee?

        public init(gasFee: Coinbase.DeveloperPlatform.TokenFee? = nil, protocolFee: Coinbase.DeveloperPlatform.TokenFee? = nil) {
            self.gasFee = gasFee
            self.protocolFee = protocolFee
        }
    }
}

extension Coinbase.DeveloperPlatform.GetSwapPriceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        @Named("simulationIncomplete")
        public var simulationIncomplete: Bool
        public var allowance: Coinbase.DeveloperPlatform.CommonSwapResponseIssuesAllowance?
        public var balance: Coinbase.DeveloperPlatform.CommonSwapResponseIssuesBalance?

        public init(
            simulationIncomplete: Bool,
            allowance: Coinbase.DeveloperPlatform.CommonSwapResponseIssuesAllowance? = nil,
            balance: Coinbase.DeveloperPlatform.CommonSwapResponseIssuesBalance? = nil
        ) {
            self.simulationIncomplete = simulationIncomplete
            self.allowance = allowance
            self.balance = balance
        }
    }
}

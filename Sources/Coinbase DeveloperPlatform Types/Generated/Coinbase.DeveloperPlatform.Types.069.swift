import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSwapQuoteResponse: Hashable, Sendable, JSON.Coded {
        public var transaction: Coinbase.DeveloperPlatform.CreateSwapQuoteResponse.Transaction
        @Named("blockNumber")
        public var blockNumber: String
        @Named("toAmount")
        public var toAmount: String
        @Named("toToken")
        public var toToken: String
        public var fees: Coinbase.DeveloperPlatform.CreateSwapQuoteResponse.Fees
        public var issues: Coinbase.DeveloperPlatform.CreateSwapQuoteResponse.Issues
        @Named("liquidityAvailable")
        public var liquidityAvailable: Bool
        @Named("minToAmount")
        public var minToAmount: String
        @Named("fromAmount")
        public var fromAmount: String
        @Named("fromToken")
        public var fromToken: String
        public var permit2: Coinbase.DeveloperPlatform.SwapPermit2Approval?

        public init(
            transaction: Coinbase.DeveloperPlatform.CreateSwapQuoteResponse.Transaction,
            blockNumber: String,
            toAmount: String,
            toToken: String,
            fees: Coinbase.DeveloperPlatform.CreateSwapQuoteResponse.Fees,
            issues: Coinbase.DeveloperPlatform.CreateSwapQuoteResponse.Issues,
            liquidityAvailable: Bool,
            minToAmount: String,
            fromAmount: String,
            fromToken: String,
            permit2: Coinbase.DeveloperPlatform.SwapPermit2Approval? = nil
        ) {
            self.transaction = transaction
            self.blockNumber = blockNumber
            self.toAmount = toAmount
            self.toToken = toToken
            self.fees = fees
            self.issues = issues
            self.liquidityAvailable = liquidityAvailable
            self.minToAmount = minToAmount
            self.fromAmount = fromAmount
            self.fromToken = fromToken
            self.permit2 = permit2
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateSwapQuoteResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var to: String
        public var data: String
        public var gas: String
        @Named("gasPrice")
        public var gasPrice: String
        public var value: String

        public init(to: String, data: String, gas: String, gasPrice: String, value: String) {
            self.to = to
            self.data = data
            self.gas = gas
            self.gasPrice = gasPrice
            self.value = value
        }
    }
}

extension Coinbase.DeveloperPlatform.CreateSwapQuoteResponse {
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

extension Coinbase.DeveloperPlatform.CreateSwapQuoteResponse {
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

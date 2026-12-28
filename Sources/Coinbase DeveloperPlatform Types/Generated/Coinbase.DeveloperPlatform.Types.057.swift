public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferEstimate: Hashable, Sendable, JSON.Coded {
        @Named("estimatedAt")
        public var estimatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("exchangeRate")
        public var exchangeRate: Coinbase.DeveloperPlatform.TransferExchangeRate?
        @Named("targetAmount")
        public var targetAmount: String?
        @Named("targetAsset")
        public var targetAsset: String?
        public var fees: [Coinbase.DeveloperPlatform.TransferFee]?

        public init(
            estimatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            exchangeRate: Coinbase.DeveloperPlatform.TransferExchangeRate? = nil,
            targetAmount: String? = nil,
            targetAsset: String? = nil,
            fees: [Coinbase.DeveloperPlatform.TransferFee]? = nil
        ) {
            self.estimatedAt = estimatedAt
            self.exchangeRate = exchangeRate
            self.targetAmount = targetAmount
            self.targetAsset = targetAsset
            self.fees = fees
        }
    }
}

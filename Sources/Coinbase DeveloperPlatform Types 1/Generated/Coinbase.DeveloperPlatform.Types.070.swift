import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesMap: Hashable, Sendable, JSON.Coded {
        @Named("custodyCrypto")
        public var custodyCrypto: Coinbase.DeveloperPlatform.Capability?
        @Named("custodyFiat")
        public var custodyFiat: Coinbase.DeveloperPlatform.Capability?
        @Named("custodyStablecoin")
        public var custodyStablecoin: Coinbase.DeveloperPlatform.Capability?
        @Named("tradeCrypto")
        public var tradeCrypto: Coinbase.DeveloperPlatform.Capability?
        @Named("tradeStablecoin")
        public var tradeStablecoin: Coinbase.DeveloperPlatform.Capability?
        @Named("transferCrypto")
        public var transferCrypto: Coinbase.DeveloperPlatform.Capability?
        @Named("transferFiat")
        public var transferFiat: Coinbase.DeveloperPlatform.Capability?
        @Named("transferStablecoin")
        public var transferStablecoin: Coinbase.DeveloperPlatform.Capability?

        public init(
            custodyCrypto: Coinbase.DeveloperPlatform.Capability? = nil,
            custodyFiat: Coinbase.DeveloperPlatform.Capability? = nil,
            custodyStablecoin: Coinbase.DeveloperPlatform.Capability? = nil,
            tradeCrypto: Coinbase.DeveloperPlatform.Capability? = nil,
            tradeStablecoin: Coinbase.DeveloperPlatform.Capability? = nil,
            transferCrypto: Coinbase.DeveloperPlatform.Capability? = nil,
            transferFiat: Coinbase.DeveloperPlatform.Capability? = nil,
            transferStablecoin: Coinbase.DeveloperPlatform.Capability? = nil
        ) {
            self.custodyCrypto = custodyCrypto
            self.custodyFiat = custodyFiat
            self.custodyStablecoin = custodyStablecoin
            self.tradeCrypto = tradeCrypto
            self.tradeStablecoin = tradeStablecoin
            self.transferCrypto = transferCrypto
            self.transferFiat = transferFiat
            self.transferStablecoin = transferStablecoin
        }
    }
}

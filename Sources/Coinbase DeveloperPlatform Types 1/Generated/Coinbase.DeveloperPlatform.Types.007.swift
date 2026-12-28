import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesMapInput: Hashable, Sendable, JSON.Coded {
        @Named("custodyCrypto")
        public var custodyCrypto: Coinbase.DeveloperPlatform.CapabilityInput?
        @Named("custodyFiat")
        public var custodyFiat: Coinbase.DeveloperPlatform.CapabilityInput?
        @Named("custodyStablecoin")
        public var custodyStablecoin: Coinbase.DeveloperPlatform.CapabilityInput?
        @Named("tradeCrypto")
        public var tradeCrypto: Coinbase.DeveloperPlatform.CapabilityInput?
        @Named("tradeStablecoin")
        public var tradeStablecoin: Coinbase.DeveloperPlatform.CapabilityInput?
        @Named("transferCrypto")
        public var transferCrypto: Coinbase.DeveloperPlatform.CapabilityInput?
        @Named("transferFiat")
        public var transferFiat: Coinbase.DeveloperPlatform.CapabilityInput?
        @Named("transferStablecoin")
        public var transferStablecoin: Coinbase.DeveloperPlatform.CapabilityInput?

        public init(
            custodyCrypto: Coinbase.DeveloperPlatform.CapabilityInput? = nil,
            custodyFiat: Coinbase.DeveloperPlatform.CapabilityInput? = nil,
            custodyStablecoin: Coinbase.DeveloperPlatform.CapabilityInput? = nil,
            tradeCrypto: Coinbase.DeveloperPlatform.CapabilityInput? = nil,
            tradeStablecoin: Coinbase.DeveloperPlatform.CapabilityInput? = nil,
            transferCrypto: Coinbase.DeveloperPlatform.CapabilityInput? = nil,
            transferFiat: Coinbase.DeveloperPlatform.CapabilityInput? = nil,
            transferStablecoin: Coinbase.DeveloperPlatform.CapabilityInput? = nil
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

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LendPosition: Hashable, Sendable, JSON.Coded {
        @Named("vaultId")
        public var vaultId: String
        public let network: Coinbase.DeveloperPlatform.LendPosition.Network
        @Named("underlyingAsset")
        public var underlyingAsset: String
        @Named("vaultShares")
        public var vaultShares: String
        @Named("assetBalance")
        public var assetBalance: String

        public init(vaultId: String, underlyingAsset: String, vaultShares: String, assetBalance: String) {
            self.vaultId = vaultId
            self.underlyingAsset = underlyingAsset
            self.vaultShares = vaultShares
            self.assetBalance = assetBalance
            self.network = .base
        }

        private init(vaultId: String, network: Coinbase.DeveloperPlatform.LendPosition.Network, underlyingAsset: String, vaultShares: String, assetBalance: String) {
            self.vaultId = vaultId
            self.network = network
            self.underlyingAsset = underlyingAsset
            self.vaultShares = vaultShares
            self.assetBalance = assetBalance
        }
    }
}

extension Coinbase.DeveloperPlatform.LendPosition.Network {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.LendPosition {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base
    }
}

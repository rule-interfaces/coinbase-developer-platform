public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vault: Hashable, Sendable, JSON.Coded {
        @Named("vaultId")
        public var vaultId: String
        public var address: String
        @Named("catalogVaultId")
        public var catalogVaultId: String
        @Named("performanceFeeBps")
        public var performanceFeeBps: Int64
        @Named("feeRecipientAddress")
        public var feeRecipientAddress: String
        public let network: Coinbase.DeveloperPlatform.Vault.Network
        public var status: Coinbase.DeveloperPlatform.Vault.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("underlyingAsset")
        public var underlyingAsset: String
        public var metrics: Coinbase.DeveloperPlatform.VaultMetrics?

        public init(
            vaultId: String,
            address: String,
            catalogVaultId: String,
            performanceFeeBps: Int64,
            feeRecipientAddress: String,
            status: Coinbase.DeveloperPlatform.Vault.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            underlyingAsset: String,
            metrics: Coinbase.DeveloperPlatform.VaultMetrics? = nil
        ) {
            self.vaultId = vaultId
            self.address = address
            self.catalogVaultId = catalogVaultId
            self.performanceFeeBps = performanceFeeBps
            self.feeRecipientAddress = feeRecipientAddress
            self.status = status
            self.createdAt = createdAt
            self.underlyingAsset = underlyingAsset
            self.metrics = metrics
            self.network = .base
        }

        private init(
            vaultId: String,
            address: String,
            catalogVaultId: String,
            performanceFeeBps: Int64,
            feeRecipientAddress: String,
            network: Coinbase.DeveloperPlatform.Vault.Network,
            status: Coinbase.DeveloperPlatform.Vault.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            underlyingAsset: String,
            metrics: Coinbase.DeveloperPlatform.VaultMetrics?
        ) {
            self.vaultId = vaultId
            self.address = address
            self.catalogVaultId = catalogVaultId
            self.performanceFeeBps = performanceFeeBps
            self.feeRecipientAddress = feeRecipientAddress
            self.network = network
            self.status = status
            self.createdAt = createdAt
            self.underlyingAsset = underlyingAsset
            self.metrics = metrics
        }
    }
}

extension Coinbase.DeveloperPlatform.Vault.Network {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.Vault.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.Vault {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base
    }
}

extension Coinbase.DeveloperPlatform.Vault {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case failed
        case other(String)
    }
}

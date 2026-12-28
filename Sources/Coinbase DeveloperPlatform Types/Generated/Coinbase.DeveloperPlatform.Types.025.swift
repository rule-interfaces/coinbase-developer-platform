public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendPermissionResponseObject: Hashable, Sendable, JSON.Coded {
        public var permission: Coinbase.DeveloperPlatform.SpendPermission
        @Named("permissionHash")
        public var permissionHash: String
        public var revoked: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var network: Coinbase.DeveloperPlatform.SpendPermissionResponseObject.Network
        @Named("revokedAt")
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            permission: Coinbase.DeveloperPlatform.SpendPermission,
            permissionHash: String,
            revoked: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            network: Coinbase.DeveloperPlatform.SpendPermissionResponseObject.Network,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.permission = permission
            self.permissionHash = permissionHash
            self.revoked = revoked
            self.createdAt = createdAt
            self.network = network
            self.revokedAt = revokedAt
        }
    }
}

extension Coinbase.DeveloperPlatform.SpendPermissionResponseObject.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base": .base
            case "base-sepolia": .baseSepolia
            case "ethereum": .ethereum
            case "ethereum-sepolia": .ethereumSepolia
            case "optimism": .optimism
            case "arbitrum": .arbitrum
            case "avalanche": .avalanche
            case "polygon": .polygon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base: "base"
        case .baseSepolia: "base-sepolia"
        case .ethereum: "ethereum"
        case .ethereumSepolia: "ethereum-sepolia"
        case .optimism: "optimism"
        case .arbitrum: "arbitrum"
        case .avalanche: "avalanche"
        case .polygon: "polygon"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.SpendPermissionResponseObject {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base
        case baseSepolia
        case ethereum
        case ethereumSepolia
        case optimism
        case arbitrum
        case avalanche
        case polygon
        case other(String)
    }
}

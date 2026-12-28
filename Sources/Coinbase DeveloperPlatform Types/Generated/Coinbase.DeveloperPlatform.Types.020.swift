import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowProduct: Hashable, Sendable, JSON.Coded {
        @Named("borrowProductId")
        public var borrowProductId: String
        public let network: Coinbase.DeveloperPlatform.BorrowProduct.Network
        public var name: String
        public var venue: Coinbase.DeveloperPlatform.BorrowProductVenue
        public var assets: [Coinbase.DeveloperPlatform.BorrowProductAsset]
        public var snapshot: Coinbase.DeveloperPlatform.BorrowProductSnapshot
        @Named("protocolDetails")
        public var protocolDetails: Coinbase.DeveloperPlatform.MorphoBlueProtocolDetails

        public init(
            borrowProductId: String,
            name: String,
            venue: Coinbase.DeveloperPlatform.BorrowProductVenue,
            assets: [Coinbase.DeveloperPlatform.BorrowProductAsset],
            snapshot: Coinbase.DeveloperPlatform.BorrowProductSnapshot,
            protocolDetails: Coinbase.DeveloperPlatform.MorphoBlueProtocolDetails
        ) {
            self.borrowProductId = borrowProductId
            self.name = name
            self.venue = venue
            self.assets = assets
            self.snapshot = snapshot
            self.protocolDetails = protocolDetails
            self.network = .base
        }

        private init(
            borrowProductId: String,
            network: Coinbase.DeveloperPlatform.BorrowProduct.Network,
            name: String,
            venue: Coinbase.DeveloperPlatform.BorrowProductVenue,
            assets: [Coinbase.DeveloperPlatform.BorrowProductAsset],
            snapshot: Coinbase.DeveloperPlatform.BorrowProductSnapshot,
            protocolDetails: Coinbase.DeveloperPlatform.MorphoBlueProtocolDetails
        ) {
            self.borrowProductId = borrowProductId
            self.network = network
            self.name = name
            self.venue = venue
            self.assets = assets
            self.snapshot = snapshot
            self.protocolDetails = protocolDetails
        }
    }
}

extension Coinbase.DeveloperPlatform.BorrowProduct.Network {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.BorrowProduct {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base
    }
}

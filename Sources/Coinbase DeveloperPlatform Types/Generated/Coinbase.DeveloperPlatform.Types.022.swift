import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowPosition: Hashable, Sendable, JSON.Coded {
        @Named("borrowProductId")
        public var borrowProductId: String
        public var address: String
        public let network: Coinbase.DeveloperPlatform.BorrowPosition.Network
        public var snapshot: Coinbase.DeveloperPlatform.BorrowProductSnapshot
        @Named("onchainState")
        public var onchainState: Coinbase.DeveloperPlatform.MorphoBlueOnchainState

        public init(borrowProductId: String, address: String, snapshot: Coinbase.DeveloperPlatform.BorrowProductSnapshot, onchainState: Coinbase.DeveloperPlatform.MorphoBlueOnchainState) {
            self.borrowProductId = borrowProductId
            self.address = address
            self.snapshot = snapshot
            self.onchainState = onchainState
            self.network = .base
        }

        private init(
            borrowProductId: String,
            address: String,
            network: Coinbase.DeveloperPlatform.BorrowPosition.Network,
            snapshot: Coinbase.DeveloperPlatform.BorrowProductSnapshot,
            onchainState: Coinbase.DeveloperPlatform.MorphoBlueOnchainState
        ) {
            self.borrowProductId = borrowProductId
            self.address = address
            self.network = network
            self.snapshot = snapshot
            self.onchainState = onchainState
        }
    }
}

extension Coinbase.DeveloperPlatform.BorrowPosition.Network {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.BorrowPosition {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base
    }
}

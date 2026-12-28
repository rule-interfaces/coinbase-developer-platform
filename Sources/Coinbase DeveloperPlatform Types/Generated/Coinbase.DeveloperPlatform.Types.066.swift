import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MorphoBlueOnchainState: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.MorphoBlueOnchainState.TypeValue
        public var collateral: [Coinbase.DeveloperPlatform.BorrowPositionAssetAmount]
        public var debt: [Coinbase.DeveloperPlatform.BorrowPositionDebt]
        @Named("healthStatus")
        public var healthStatus: Coinbase.DeveloperPlatform.MorphoBlueOnchainState.HealthStatus
        @Named("healthFactor")
        public var healthFactor: String?
        @Named("currentLtvBps")
        public var currentLtvBps: Int64?
        @Named("liquidationThresholdBps")
        public var liquidationThresholdBps: Int64?

        public init(
            collateral: [Coinbase.DeveloperPlatform.BorrowPositionAssetAmount],
            debt: [Coinbase.DeveloperPlatform.BorrowPositionDebt],
            healthStatus: Coinbase.DeveloperPlatform.MorphoBlueOnchainState.HealthStatus,
            healthFactor: String? = nil,
            currentLtvBps: Int64? = nil,
            liquidationThresholdBps: Int64? = nil
        ) {
            self.collateral = collateral
            self.debt = debt
            self.healthStatus = healthStatus
            self.healthFactor = healthFactor
            self.currentLtvBps = currentLtvBps
            self.liquidationThresholdBps = liquidationThresholdBps
            self.type = .morphoBlue
        }

        private init(
            type: Coinbase.DeveloperPlatform.MorphoBlueOnchainState.TypeValue,
            collateral: [Coinbase.DeveloperPlatform.BorrowPositionAssetAmount],
            debt: [Coinbase.DeveloperPlatform.BorrowPositionDebt],
            healthStatus: Coinbase.DeveloperPlatform.MorphoBlueOnchainState.HealthStatus,
            healthFactor: String?,
            currentLtvBps: Int64?,
            liquidationThresholdBps: Int64?
        ) {
            self.type = type
            self.collateral = collateral
            self.debt = debt
            self.healthStatus = healthStatus
            self.healthFactor = healthFactor
            self.currentLtvBps = currentLtvBps
            self.liquidationThresholdBps = liquidationThresholdBps
        }
    }
}

extension Coinbase.DeveloperPlatform.MorphoBlueOnchainState.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.MorphoBlueOnchainState.HealthStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_debt": .noDebt
            case "healthy": .healthy
            case "undercollateralized": .undercollateralized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noDebt: "no_debt"
        case .healthy: "healthy"
        case .undercollateralized: "undercollateralized"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.MorphoBlueOnchainState {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case morphoBlue = "morpho_blue"
    }
}

extension Coinbase.DeveloperPlatform.MorphoBlueOnchainState {
    public enum HealthStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noDebt
        case healthy
        case undercollateralized
        case other(String)
    }
}

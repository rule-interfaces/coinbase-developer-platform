import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitValueUsage: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.RateLimitValueUsage.TypeValue
        @Named("windowCents")
        public var windowCents: Int64
        @Named("pendingCents")
        public var pendingCents: Int64
        @Named("operationCents")
        public var operationCents: Int64

        public init(windowCents: Int64, pendingCents: Int64, operationCents: Int64) {
            self.windowCents = windowCents
            self.pendingCents = pendingCents
            self.operationCents = operationCents
            self.type = .value
        }

        private init(type: Coinbase.DeveloperPlatform.RateLimitValueUsage.TypeValue, windowCents: Int64, pendingCents: Int64, operationCents: Int64) {
            self.type = type
            self.windowCents = windowCents
            self.pendingCents = pendingCents
            self.operationCents = operationCents
        }
    }
}

extension Coinbase.DeveloperPlatform.RateLimitValueUsage.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.RateLimitValueUsage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case value
    }
}

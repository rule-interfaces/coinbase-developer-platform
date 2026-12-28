import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitCountUsage: Hashable, Sendable, JSON.Coded {
        public let type: Coinbase.DeveloperPlatform.RateLimitCountUsage.TypeValue
        @Named("windowCount")
        public var windowCount: Int64
        @Named("pendingCount")
        public var pendingCount: Int64

        public init(windowCount: Int64, pendingCount: Int64) {
            self.windowCount = windowCount
            self.pendingCount = pendingCount
            self.type = .count
        }

        private init(type: Coinbase.DeveloperPlatform.RateLimitCountUsage.TypeValue, windowCount: Int64, pendingCount: Int64) {
            self.type = type
            self.windowCount = windowCount
            self.pendingCount = pendingCount
        }
    }
}

extension Coinbase.DeveloperPlatform.RateLimitCountUsage.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.RateLimitCountUsage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case count
    }
}

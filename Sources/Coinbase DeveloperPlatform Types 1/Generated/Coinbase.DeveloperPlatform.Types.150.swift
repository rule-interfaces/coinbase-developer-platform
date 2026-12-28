public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ResourceQuality: Hashable, Sendable, JSON.Coded {
        @Named("l30DaysTotalCalls")
        public var l30DaysTotalCalls: Int64?
        @Named("l30DaysUniquePayers")
        public var l30DaysUniquePayers: Int64?
        @Named("lastCalledAt")
        public var lastCalledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(l30DaysTotalCalls: Int64? = nil, l30DaysUniquePayers: Int64? = nil, lastCalledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.l30DaysTotalCalls = l30DaysTotalCalls
            self.l30DaysUniquePayers = l30DaysUniquePayers
            self.lastCalledAt = lastCalledAt
        }
    }
}

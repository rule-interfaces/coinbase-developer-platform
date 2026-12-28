public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultMetrics: Hashable, Sendable, JSON.Coded {
        @Named("apyBps")
        public var apyBps: Int64?
        @Named("apyUpdatedAt")
        public var apyUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tvl: String?
        @Named("tvlUpdatedAt")
        public var tvlUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(apyBps: Int64? = nil, apyUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, tvl: String? = nil, tvlUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.apyBps = apyBps
            self.apyUpdatedAt = apyUpdatedAt
            self.tvl = tvl
            self.tvlUpdatedAt = tvlUpdatedAt
        }
    }
}

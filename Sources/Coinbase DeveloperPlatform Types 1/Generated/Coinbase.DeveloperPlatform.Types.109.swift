public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorrowProductSnapshot: Hashable, Sendable, JSON.Coded {
        @Named("blockNumber")
        public var blockNumber: Int64
        @Named("blockHash")
        public var blockHash: String
        @Named("blockTimestamp")
        public var blockTimestamp: Int64
        @Named("observedAt")
        public var observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(blockNumber: Int64, blockHash: String, blockTimestamp: Int64, observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.blockNumber = blockNumber
            self.blockHash = blockHash
            self.blockTimestamp = blockTimestamp
            self.observedAt = observedAt
        }
    }
}

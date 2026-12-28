public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUserSolanaAccount: Hashable, Sendable, JSON.Coded {
        public var address: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("exportedAt")
        public var exportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ejectedAt")
        public var ejectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            address: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            exportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ejectedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.address = address
            self.createdAt = createdAt
            self.exportedAt = exportedAt
            self.ejectedAt = ejectedAt
        }
    }
}

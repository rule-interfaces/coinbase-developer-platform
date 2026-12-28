public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TosAcceptance: Hashable, Sendable, JSON.Coded {
        @Named("versionId")
        public var versionId: String
        public var language: String
        @Named("acceptedAt")
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(versionId: String, language: String, acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.versionId = versionId
            self.language = language
            self.acceptedAt = acceptedAt
        }
    }
}

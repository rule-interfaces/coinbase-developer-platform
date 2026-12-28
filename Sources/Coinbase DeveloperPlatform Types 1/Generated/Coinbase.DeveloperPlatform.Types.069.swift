public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfService: Hashable, Sendable, JSON.Coded {
        @Named("versionId")
        public var versionId: String
        public var languages: [String]
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(versionId: String, languages: [String], url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.versionId = versionId
            self.languages = languages
            self.url = url
            self.deadline = deadline
        }
    }
}

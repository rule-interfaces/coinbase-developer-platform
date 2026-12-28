public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvmSmartAccount: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var owners: [String]
        public var name: String?
        public var policies: [String]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            address: String,
            owners: [String],
            name: String? = nil,
            policies: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.address = address
            self.owners = owners
            self.name = name
            self.policies = policies
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUserEvmSmartAccount: Hashable, Sendable, JSON.Coded {
        public var address: String
        @Named("ownerAddresses")
        public var ownerAddresses: [String]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(address: String, ownerAddresses: [String], createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.address = address
            self.ownerAddresses = ownerAddresses
            self.createdAt = createdAt
        }
    }
}

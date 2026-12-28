public import Coder
import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        @Named("customerId")
        public var customerId: String
        public let type: Coinbase.DeveloperPlatform.Customer.TypeValue
        public var capabilities: Coinbase.DeveloperPlatform.CapabilitiesMap
        public var requirements: [String: Coinbase.DeveloperPlatform.Requirement]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var individual: Coinbase.DeveloperPlatform.Individual?
        @Named("projectIds")
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("tosAcceptances")
        public var tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]?

        public init(
            customerId: String,
            capabilities: Coinbase.DeveloperPlatform.CapabilitiesMap,
            requirements: [String: Coinbase.DeveloperPlatform.Requirement],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            individual: Coinbase.DeveloperPlatform.Individual? = nil,
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]? = nil
        ) {
            self.customerId = customerId
            self.capabilities = capabilities
            self.requirements = requirements
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.individual = individual
            self.projectIds = projectIds
            self.tosAcceptances = tosAcceptances
            self.type = .individual
        }

        private init(
            customerId: String,
            type: Coinbase.DeveloperPlatform.Customer.TypeValue,
            capabilities: Coinbase.DeveloperPlatform.CapabilitiesMap,
            requirements: [String: Coinbase.DeveloperPlatform.Requirement],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            individual: Coinbase.DeveloperPlatform.Individual?,
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?,
            tosAcceptances: [Coinbase.DeveloperPlatform.TosAcceptance]?
        ) {
            self.customerId = customerId
            self.type = type
            self.capabilities = capabilities
            self.requirements = requirements
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.individual = individual
            self.projectIds = projectIds
            self.tosAcceptances = tosAcceptances
        }
    }
}

extension Coinbase.DeveloperPlatform.Customer.TypeValue {
    public var description: String { rawValue }
}

extension Coinbase.DeveloperPlatform.Customer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case individual
    }
}

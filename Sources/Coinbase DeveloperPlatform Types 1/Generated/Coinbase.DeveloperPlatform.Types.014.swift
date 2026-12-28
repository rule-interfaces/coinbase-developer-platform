import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DepositTravelRuleResponse: Hashable, Sendable, JSON.Coded {
        public var status: Coinbase.DeveloperPlatform.DepositTravelRuleResponse.Status
        @Named("missingFields")
        public var missingFields: [String]?
        public var reason: String?

        public init(status: Coinbase.DeveloperPlatform.DepositTravelRuleResponse.Status, missingFields: [String]? = nil, reason: String? = nil) {
            self.status = status
            self.missingFields = missingFields
            self.reason = reason
        }
    }
}

extension Coinbase.DeveloperPlatform.DepositTravelRuleResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incomplete": .incomplete
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incomplete: "incomplete"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.DepositTravelRuleResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incomplete
        case completed
        case other(String)
    }
}

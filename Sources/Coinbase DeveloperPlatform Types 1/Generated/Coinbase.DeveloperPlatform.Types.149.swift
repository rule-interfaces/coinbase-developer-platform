import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X402ValidateSimulation: Hashable, Sendable, JSON.Coded {
        public var outcome: Coinbase.DeveloperPlatform.X402ValidateSimulation.Outcome
        @Named("rejectionReason")
        public var rejectionReason: String?

        public init(outcome: Coinbase.DeveloperPlatform.X402ValidateSimulation.Outcome, rejectionReason: String? = nil) {
            self.outcome = outcome
            self.rejectionReason = rejectionReason
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateSimulation.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Coinbase.DeveloperPlatform.X402ValidateSimulation {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case rejected
        case other(String)
    }
}

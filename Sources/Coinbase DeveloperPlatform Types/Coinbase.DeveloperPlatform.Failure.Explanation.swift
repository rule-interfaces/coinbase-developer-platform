import Coder_Macros
public import Coinbase_DeveloperPlatform_Types_1
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("errorType")
        public var kind: String?
        @Named("errorMessage")
        public var message: String?
        @Named("correlationId")
        public var correlation: String?

        public init(kind: String? = nil, message: String? = nil, correlation: String? = nil) {
            self.kind = kind
            self.message = message
            self.correlation = correlation
        }
    }
}

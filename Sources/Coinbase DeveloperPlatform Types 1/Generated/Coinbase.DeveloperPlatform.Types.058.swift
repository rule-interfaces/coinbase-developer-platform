import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IosAssertionPayload: Hashable, Sendable, JSON.Coded {
        @Named("keyId")
        public var keyId: String
        public var assertion: String

        public init(keyId: String, assertion: String) {
            self.keyId = keyId
            self.assertion = assertion
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidIntegrityPayload: Hashable, Sendable, JSON.Coded {
        @Named("integrityToken")
        public var integrityToken: String

        public init(integrityToken: String) {
            self.integrityToken = integrityToken
        }
    }
}

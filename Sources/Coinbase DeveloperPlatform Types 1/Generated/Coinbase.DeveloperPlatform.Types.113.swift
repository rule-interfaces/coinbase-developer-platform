import Coder_Macros
public import JSON
public import JSON_Macros

extension Coinbase.DeveloperPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwapUnavailableResponse: Hashable, Sendable, JSON.Coded {
        @Named("liquidityAvailable")
        public var liquidityAvailable: Bool

        public init(liquidityAvailable: Bool) {
            self.liquidityAvailable = liquidityAvailable
        }
    }
}

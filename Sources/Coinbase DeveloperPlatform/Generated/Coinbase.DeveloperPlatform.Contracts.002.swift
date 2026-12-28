public import Coinbase_DeveloperPlatform_Types

extension Coinbase.DeveloperPlatform {
    public struct Path: Sendable {
        package let contract: CoinbaseDeveloperPlatformContracts.API

        public init(_ api: CoinbaseDeveloperPlatformContracts.API) { contract = api }
    }
}

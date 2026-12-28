#if HTTPClient
    import Coinbase_DeveloperPlatform

    extension Coinbase.DeveloperPlatform.Credential {
        @frozen public enum Failure: Swift.Error, Hashable, Sendable {
            case key
            case wallet
        }
    }
#endif

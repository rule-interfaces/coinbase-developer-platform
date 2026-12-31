#if HTTPClient
    import Coinbase_DeveloperPlatform

    extension Coinbase.DeveloperPlatform.Credential {
        @frozen public enum Failure: Swift.Error, Hashable {
            case key
            case wallet
        }
    }
#endif

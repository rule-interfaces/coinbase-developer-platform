public import Coinbase_DeveloperPlatform

extension Coinbase.DeveloperPlatform.API {
    public enum Laws {}
}

extension Coinbase.DeveloperPlatform.API.Laws {
    public static func reads(_ call: Coinbase.DeveloperPlatform.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Coinbase.DeveloperPlatform.API.router)
    }
}

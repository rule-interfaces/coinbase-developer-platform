import Coinbase_DeveloperPlatform
import Testing

@Suite struct `Coinbase.DeveloperPlatform.Key.Secret Tests` {}

extension `Coinbase.DeveloperPlatform.Key.Secret Tests` {
    @Test
    func `a dump of a key secret shows none of its text`() {
        let secret = Coinbase.DeveloperPlatform.Key.Secret("zzzzzzzz")

        var shown = ""
        dump(secret, to: &shown)

        #expect(!shown.contains("zzzzzzzz"))
        #expect(shown.contains("hidden"))
    }
}

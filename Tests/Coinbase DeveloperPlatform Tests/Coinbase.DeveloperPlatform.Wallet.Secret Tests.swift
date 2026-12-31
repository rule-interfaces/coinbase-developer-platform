import Coinbase_DeveloperPlatform
import Testing

@Suite struct `Coinbase.DeveloperPlatform.Wallet.Secret Tests` {}

extension `Coinbase.DeveloperPlatform.Wallet.Secret Tests` {
    @Test
    func `a dump of a wallet secret shows none of its text`() {
        let secret = Coinbase.DeveloperPlatform.Wallet.Secret("zzzzzzzz")

        var shown = ""
        dump(secret, to: &shown)

        #expect(!shown.contains("zzzzzzzz"))
        #expect(shown.contains("hidden"))
    }
}

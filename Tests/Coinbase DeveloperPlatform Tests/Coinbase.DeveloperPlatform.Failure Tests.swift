import Byte
import Coinbase_DeveloperPlatform
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Coinbase.DeveloperPlatform.Failure Tests` {}

extension `Coinbase.DeveloperPlatform.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Coinbase.DeveloperPlatform.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Coinbase.DeveloperPlatform.Failure.unreadable) {
            _ = try await Coinbase.DeveloperPlatform.Path(api).evm.accounts.list()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Coinbase.DeveloperPlatform.Failure.unreachable) {
                _ = try await Coinbase.DeveloperPlatform.Path(Coinbase.DeveloperPlatform.API(over: network)).evm.accounts.list()
            }
        }
    #endif
}

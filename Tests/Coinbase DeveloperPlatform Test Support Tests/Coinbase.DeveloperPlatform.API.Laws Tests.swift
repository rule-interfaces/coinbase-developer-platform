import Byte
import Coinbase_DeveloperPlatform
import Coinbase_DeveloperPlatform_Test_Support
import Testing

@Suite struct `Coinbase.DeveloperPlatform.API.Laws Tests` {}

extension `Coinbase.DeveloperPlatform.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Coinbase.DeveloperPlatform.API.Call = .evm(.accounts(.get(.init(address: "0x1"))))
        let api = Coinbase.DeveloperPlatform.API(sending: { request in
            guard request.target.reference == "/platform/v2/evm/accounts/0x1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"address":"0x1"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Coinbase.DeveloperPlatform.API.router.request(for: call).target.reference == "/platform/v2/evm/accounts/0x1")
        #expect(try Coinbase.DeveloperPlatform.API.Laws.reads(call))
        #expect(try await Coinbase.DeveloperPlatform.Path(api).evm.accounts("0x1").get().address == "0x1")
    }
}

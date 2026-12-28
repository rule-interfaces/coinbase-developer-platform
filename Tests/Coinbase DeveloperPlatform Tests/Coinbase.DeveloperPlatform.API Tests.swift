import Byte
import Coinbase_DeveloperPlatform
import Coinbase_DeveloperPlatform_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Coinbase.DeveloperPlatform.API Tests` {}

extension `Coinbase.DeveloperPlatform.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Coinbase.DeveloperPlatform.Path {
        Coinbase.DeveloperPlatform.Path(
            Coinbase.DeveloperPlatform.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of an account request is read and written back`() throws {
        let example = #"{"name":"my-wallet","accountPolicy":"123e4567-e89b-12d3-a456-426614174000"}"#
        let request = try CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Create.coder.parse(json: Self.json(example))

        #expect(request.name == "my-wallet")
        #expect(try Self.members(CoinbaseDeveloperPlatformContracts2.Evm.Accounts.Request.Create.coder.json(request)) == Self.members(Self.json(example)))
    }

    @Test
    func `the example of an error is the refusal of a call`() async {
        let body = #"{"errorType":"invalid_request","errorMessage":"Invalid request.","correlationId":"41deb8d59a9dc9a7-IAD"}"#
        let platform = Self.answering(.badRequest, body)

        await #expect(throws: Coinbase.DeveloperPlatform.Failure.refused(.badRequest, type: "invalid_request", message: "Invalid request.", correlation: "41deb8d59a9dc9a7-IAD")) {
            _ = try await platform.evm.accounts.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Coinbase.DeveloperPlatform.Failure.refused(.badRequest, type: "invalid_request", message: "no name", correlation: nil)
        var response = HTTP.Router.Response(status: .ok)
        try Coinbase.DeveloperPlatform.Failure.refusal.serialize(failure, into: &response)

        #expect(try Coinbase.DeveloperPlatform.Failure.refusal.parse(&response) == failure)
    }
}

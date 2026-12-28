#if HTTPClient
    import ASCII
    import Byte
    import Coinbase_DeveloperPlatform
    @testable import Coinbase_DeveloperPlatform_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_4648
    import IETF_RFC_7515
    import IETF_RFC_7518
    import IETF_RFC_7518_IETF_RFC_8037
    import IETF_RFC_8032
    import IETF_RFC_8259
    import IETF_RFC_9110
    import NIST_FIPS_180
    import NIST_FIPS_186
    import Synchronization
    import Testing

    @Suite struct `Coinbase.DeveloperPlatform Tests` {}

    extension `Coinbase.DeveloperPlatform Tests` {
        static let scalar = [UInt8](repeating: 7, count: 32)

        static func base64(_ bytes: [UInt8]) -> Swift.String {
            var codes: [ASCII.Code] = []
            IETF.RFC.`4648`.Base64.encode(bytes.map(Byte.init(bitPattern:)), into: &codes, padding: .included)
            return Swift::String(decoding: codes.map { $0.byte.bitPattern }, as: UTF8.self)
        }

        static var edwards: Coinbase.DeveloperPlatform.Key.Secret {
            get throws {
                let key = try IETF.RFC.`8032`.Ed25519.PrivateKey(rawRepresentation: scalar)
                return .init(base64(scalar + key.publicKey.rawRepresentation))
            }
        }

        static var elliptic: Coinbase.DeveloperPlatform.Key.Secret {
            let head: [UInt8] = [0x30, 0x31, 0x02, 0x01, 0x01, 0x04, 0x20]
            let curve: [UInt8] = [0xa0, 0x0a, 0x06, 0x08, 0x2a, 0x86, 0x48, 0xce, 0x3d, 0x03, 0x01, 0x07]
            let label = "EC " + "PRIVATE KEY"
            return .init("-----BEGIN \(label)-----\n\(base64(head + scalar + curve))\n-----END \(label)-----\n")
        }

        static var wallet: Coinbase.DeveloperPlatform.Wallet.Secret {
            let head: [UInt8] = [
                0x30, 0x41, 0x02, 0x01, 0x00, 0x30, 0x13, 0x06, 0x07, 0x2a, 0x86, 0x48, 0xce, 0x3d, 0x02, 0x01,
                0x06, 0x08, 0x2a, 0x86, 0x48, 0xce, 0x3d, 0x03, 0x01, 0x07, 0x04, 0x27, 0x30, 0x25, 0x02, 0x01, 0x01, 0x04, 0x20,
            ]
            return .init(base64(head + scalar))
        }

        static func sent(secret: Coinbase.DeveloperPlatform.Key.Secret) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"address":"0x1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Coinbase.DeveloperPlatform.client(
                at: Coinbase.DeveloperPlatform.origin(),
                key: .init(identifier: "key-1", secret: secret),
                wallet: Self.wallet,
                now: { 1_700_000_000 },
                over: network
            )
            _ = try await Coinbase.DeveloperPlatform.Path(Coinbase.DeveloperPlatform.API(over: client))
                .evm.accounts.create(.init(), .init(name: "my-wallet"))
            return try #require(asked.withLock { $0.first })
        }

        static func token(_ text: Swift.String) throws -> (header: IETF.RFC.`7515`.Header, claims: [Swift.String: IETF.RFC.`8259`.Value], jws: IETF.RFC.`7515`.JWS) {
            let jws = try IETF.RFC.`7515`.JWS(text)
            let claims = try #require(IETF.RFC.`8259`.Decode.parse(jws.payload).object)
            return (jws.header, Dictionary(uniqueKeysWithValues: claims.map { ($0.key, $0.value) }), jws)
        }

        @Test(arguments: ["EdDSA", "ES256"])
        func `the client sends a whole request with a token that the public key verifies`(algorithm: Swift.String) async throws {
            let request = try await Self.sent(secret: algorithm == "EdDSA" ? Self.edwards : Self.elliptic)

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.cdp.coinbase.com/platform/v2/evm/accounts")
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"name":"my-wallet"}"#)

            let bearer = try #require(request.headers[.authorization].map(\.text).first)
            #expect(bearer.hasPrefix("Bearer "))
            let token = try Self.token(Swift::String(bearer.dropFirst(7)))
            #expect(token.header.algorithm == algorithm)
            #expect(token.header.identifier == "key-1")
            #expect(token.claims["iss"] == .string("cdp"))
            #expect(token.claims["sub"] == .string("key-1"))
            #expect(token.claims["uris"] == .array(.init([.string("POST api.cdp.coinbase.com/platform/v2/evm/accounts")])))

            let verifier: IETF.RFC.`7518`.Verifier =
                if algorithm == "EdDSA" {
                    try .init(IETF.RFC.`8032`.Ed25519.PrivateKey(rawRepresentation: Self.scalar).publicKey)
                } else {
                    .init(try NIST.FIPS.`186`.ECDSA.P256.PrivateKey(rawRepresentation: Self.scalar).publicKey)
                }
            #expect(token.jws.isValid(by: verifier))

            let wallet = try #require(request.headers[.init(unchecked: "X-Wallet-Auth")].map(\.text).first)
            let signed = try Self.token(wallet)
            let body = NIST.FIPS.`180`.SHA256.digest(#"{"name":"my-wallet"}"#.utf8.map(Byte.init(bitPattern:))).hex
            #expect(signed.claims["reqHash"] == .string(body))
            #expect(signed.jws.isValid(by: .init(try NIST.FIPS.`186`.ECDSA.P256.PrivateKey(rawRepresentation: Self.scalar).publicKey)))
        }

        @Test
        func `the body is hashed with the members of every object in order`() {
            let unordered = #"{"b":{"d":1,"c":2},"a":3}"#.utf8.map(Byte.init(bitPattern:))
            let ordered = #"{"a":3,"b":{"c":2,"d":1}}"#.utf8.map(Byte.init(bitPattern:))

            #expect(Coinbase.DeveloperPlatform.Authentication.digest(unordered) == NIST.FIPS.`180`.SHA256.digest(ordered).hex)
        }

        @Test(arguments: [
            ("POST", "/platform/v2/evm/accounts", true),
            ("POST", "/platform/v2/end-users", true),
            ("POST", "/platform/v2/end-users/u1/solana", true),
            ("DELETE", "/platform/v2/embedded-wallet-api/end-users/u1/delegation", true),
            ("GET", "/platform/v2/evm/accounts", false),
            ("POST", "/platform/v2/transfers", false),
        ])
        func `the wallet token goes with the requests that change a wallet`(method: Swift.String, path: Swift.String, expected: Bool) {
            #expect(Coinbase.DeveloperPlatform.isWalletRequest(method: method, address: path) == expected)
        }

        @Test
        func `a secret that is no key is refused`() {
            #expect(throws: Coinbase.DeveloperPlatform.Credential.Failure.key) {
                _ = try Coinbase.DeveloperPlatform.Credential.signer(Coinbase.DeveloperPlatform.Key.Secret("none"))
            }
        }
    }
#endif

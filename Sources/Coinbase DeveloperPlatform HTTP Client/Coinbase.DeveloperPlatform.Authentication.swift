#if HTTPClient
    import Byte
    import Coinbase_DeveloperPlatform
    import IETF_RFC_7515
    import IETF_RFC_7518
    import IETF_RFC_7518_IETF_RFC_8037
    import IETF_RFC_7519
    import IETF_RFC_8259
    import IETF_RFC_9562
    import NIST_FIPS_180
    import Time

    extension Coinbase.DeveloperPlatform {
        enum Authentication {}
    }

    extension Coinbase.DeveloperPlatform.Authentication {
        static let lifetime: Int64 = 120

        static func bearer(
            _ identifier: String,
            signer: IETF.RFC.`7518`.Signer,
            target: String,
            now: Int64
        ) -> String? {
            let nonce = IETF.RFC.`9562`.UUID.random().description
            return signed(
                signer: signer,
                identifier: identifier,
                extensions: ["nonce": .string(nonce)],
                claims: { () throws(IETF.RFC.`7519`.JWT.Claims.Error) in
                    try IETF.RFC.`7519`.JWT.Claims(
                        issuer: "cdp",
                        subject: identifier,
                        expiration: Time.Instant(secondsSinceUnixEpoch: now + lifetime),
                        notBefore: Time.Instant(secondsSinceUnixEpoch: now),
                        issued: Time.Instant(secondsSinceUnixEpoch: now),
                        extensions: ["uris": .array(.init([.string(target)]))]
                    )
                }
            )
        }

        static func wallet(
            signer: IETF.RFC.`7518`.Signer,
            target: String,
            content: [Byte],
            now: Int64
        ) -> String? {
            var extensions: IETF.RFC.`8259`.Object = ["uris": .array(.init([.string(target)]))]
            if !content.isEmpty {
                guard let hash = digest(content) else { return nil }
                extensions = ["uris": .array(.init([.string(target)])), "reqHash": .string(hash)]
            }
            return signed(
                signer: signer,
                identifier: nil,
                extensions: [:],
                claims: { () throws(IETF.RFC.`7519`.JWT.Claims.Error) in
                    try IETF.RFC.`7519`.JWT.Claims(
                        notBefore: Time.Instant(secondsSinceUnixEpoch: now),
                        issued: Time.Instant(secondsSinceUnixEpoch: now),
                        identifier: IETF.RFC.`9562`.UUID.random().description,
                        extensions: extensions
                    )
                }
            )
        }

        static func digest(_ content: [Byte]) -> String? {
            do throws(IETF.RFC.`8259`.Error) {
                let value = try IETF.RFC.`8259`.Decode.parse(content)
                let bytes = IETF.RFC.`8259`.Encode.encode(value, options: .init(sortKeys: true))
                return NIST.FIPS.`180`.SHA256.digest(bytes.map(Byte.init(bitPattern:))).hex
            } catch {
                return nil
            }
        }

        private static func signed(
            signer: IETF.RFC.`7518`.Signer,
            identifier: String?,
            extensions: IETF.RFC.`8259`.Object,
            claims: () throws(IETF.RFC.`7519`.JWT.Claims.Error) -> IETF.RFC.`7519`.JWT.Claims
        ) -> String? {
            do {
                let header = try IETF.RFC.`7515`.Header(
                    algorithm: signer.algorithm == .es256 ? "ES256" : "EdDSA",
                    identifier: identifier,
                    type: "JWT",
                    extensions: extensions
                )
                return try IETF.RFC.`7515`.JWS(header: header, payload: claims().bytes).signed(by: signer).description
            } catch {
                return nil
            }
        }
    }
#endif

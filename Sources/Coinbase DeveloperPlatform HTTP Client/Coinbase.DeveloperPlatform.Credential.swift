#if HTTPClient
    import Byte
    public import Coinbase_DeveloperPlatform
    import IETF_RFC_4648
    import IETF_RFC_5915
    import IETF_RFC_5958
    import IETF_RFC_7468
    import IETF_RFC_7518
    import IETF_RFC_7518_IETF_RFC_8037
    import IETF_RFC_8032
    import ISO_8825_1
    import NIST_FIPS_186

    extension Coinbase.DeveloperPlatform {
        public enum Credential {}
    }

    extension Coinbase.DeveloperPlatform.Credential {
        static func signer(
            _ secret: Coinbase.DeveloperPlatform.Key.Secret
        ) throws(Failure) -> IETF.RFC.`7518`.Signer {
            let text = secret.text.replacing("\\n", with: "\n")
            do {
                guard text.contains("BEGIN") else {
                    guard let bytes = IETF.RFC.`4648`.Base64.decode(text), bytes.count == 64 else { throw Failure.key }
                    let seed = bytes.prefix(32).map(\.bitPattern)
                    return try IETF.RFC.`7518`.Signer(
                        IETF.RFC.`8032`.Ed25519.PrivateKey(rawRepresentation: seed),
                        algorithm: .edDSA
                    )
                }
                let message = try IETF.RFC.`7468`.Message(ascii: text)
                let key = try IETF.RFC.`5915`.ECPrivateKey(derEncoded: message.contents)
                return IETF.RFC.`7518`.Signer(try NIST.FIPS.`186`.ECDSA.P256.PrivateKey(rawRepresentation: key.privateKey))
            } catch {
                throw Failure.key
            }
        }

        static func signer(
            _ secret: Coinbase.DeveloperPlatform.Wallet.Secret
        ) throws(Failure) -> IETF.RFC.`7518`.Signer {
            guard let bytes = IETF.RFC.`4648`.Base64.decode(secret.text) else { throw Failure.wallet }
            do {
                let wrapped = try IETF.RFC.`5958`.OneAsymmetricKey(derEncoded: bytes.map(\.bitPattern))
                let key = try IETF.RFC.`5915`.ECPrivateKey(derEncoded: wrapped.privateKey)
                return IETF.RFC.`7518`.Signer(try NIST.FIPS.`186`.ECDSA.P256.PrivateKey(rawRepresentation: key.privateKey))
            } catch {
                throw Failure.wallet
            }
        }
    }
#endif

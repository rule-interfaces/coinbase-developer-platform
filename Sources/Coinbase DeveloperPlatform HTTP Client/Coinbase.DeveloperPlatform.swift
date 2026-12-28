#if HTTPClient
    public import Coinbase_DeveloperPlatform
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7518
    import IETF_RFC_9110

    extension Coinbase.DeveloperPlatform {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.cdp.coinbase.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Coinbase.DeveloperPlatform.Key,
            wallet: Coinbase.DeveloperPlatform.Wallet.Secret? = nil,
            now: @escaping @Sendable () -> Int64,
            over client: HTTP.Client
        ) throws(Coinbase.DeveloperPlatform.Credential.Failure) -> HTTP.Client {
            let identifier = key.identifier
            let signer = try Coinbase.DeveloperPlatform.Credential.signer(key.secret)
            let walletSigner: IETF.RFC.`7518`.Signer? =
                if let wallet { try Coinbase.DeveloperPlatform.Credential.signer(wallet) } else { nil }
            return
                client
                .prepared { request throws(HTTP.Client.Error) in
                    guard case .resource(let address) = request.target, let base = address.base, let scheme = address.scheme else { throw .malformed }
                    let method = request.method.description
                    let path = address.path.description
                    let host = base.value.dropFirst(scheme.value.count + 3)
                    let uri = "\(method) \(host)\(path)"
                    let moment = now()
                    guard let bearer = Coinbase.DeveloperPlatform.Authentication.bearer(identifier, signer: signer, target: uri, now: moment) else {
                        throw .malformed
                    }
                    var signed = request
                    signed.headers.remove(.authorization)
                    signed.headers.append(IETF.RFC.`9110`.Field(name: .authorization, value: .init(unchecked: "Bearer \(bearer)")))
                    guard let walletSigner, Coinbase.DeveloperPlatform.isWalletRequest(method: method, address: path) else { return signed }
                    let content = request.content ?? []
                    guard let token = Coinbase.DeveloperPlatform.Authentication.wallet(signer: walletSigner, target: uri, content: content, now: moment) else {
                        throw .malformed
                    }
                    let name = IETF.RFC.`9110`.Field.Name(unchecked: "X-Wallet-Auth")
                    signed.headers.remove(name)
                    signed.headers.append(IETF.RFC.`9110`.Field(name: name, value: .init(unchecked: token)))
                    return signed
                }
                .origin(origin)
        }

        static func isWalletRequest(method: String, address: String) -> Bool {
            guard method == "POST" || method == "DELETE" || method == "PUT" else { return false }
            let parts = address.split(separator: "/")
            if address.contains("/accounts") || address.contains("/spend-permissions") || address.contains("/embedded-wallet-api/") { return true }
            if address.contains("/user-operations/prepare-and-send") || address.hasSuffix("/end-users") || address.hasSuffix("/end-users/import") { return true }
            if address.contains("/evm/smart-accounts/") && address.contains("/lend/") { return true }
            guard parts.count >= 3, parts[parts.count - 3] == "end-users" else { return false }
            return ["evm", "evm-smart-account", "solana"].contains(parts.last)
        }
    }
#endif

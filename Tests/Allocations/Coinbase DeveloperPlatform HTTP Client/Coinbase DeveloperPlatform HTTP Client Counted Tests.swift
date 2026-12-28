#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coinbase_DeveloperPlatform
    import Coinbase_DeveloperPlatform_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origin of the platform`() {
            Self.record("Coinbase.DeveloperPlatform.origin()", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Coinbase.DeveloperPlatform.origin())
                } catch {}
            }
        }

        @Test
        func `Client with a key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.cdp.coinbase.com")
            let secret = String(repeating: "A", count: 86) + "=="
            let key = Coinbase.DeveloperPlatform.Key(identifier: "key", secret: .init(secret))
            Self.record("Coinbase.DeveloperPlatform.client(at:key:wallet:now:over:)", expected: 19) {
                do throws(Coinbase.DeveloperPlatform.Credential.Failure) {
                    Benchmark.consume(try Coinbase.DeveloperPlatform.client(at: origin, key: key, now: { 0 }, over: network))
                } catch {}
            }
        }
    }
#endif

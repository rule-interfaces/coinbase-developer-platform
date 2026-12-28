#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Coder
    import Coinbase_DeveloperPlatform_Types_1
    import Email
    import JSON
    import Testing

    extension Allocations {
        private static func read(
            _ bytes: borrowing Swift.Span<Byte>,
            by coder: Coinbase.DeveloperPlatform.Alternatives<Swift.Bool>
        ) throws(JSON.Error) -> Swift.Bool {
            var events = JSON.Span.Stream(bytes)
            return try coder.parse(&events)
        }

        @Test
        func `Values with an email address`() {
            let email = Coder.Text<Email.Address>(text: "user@example.com")
            Self.record("Coinbase.DeveloperPlatform.EmailAuthentication.init(email:)", expected: 0) {
                Benchmark.consume(Coinbase.DeveloperPlatform.EmailAuthentication(email: email))
            }
            Self.record("Coinbase.DeveloperPlatform.EmailInstrument.init(email:asset:)", expected: 0) {
                Benchmark.consume(Coinbase.DeveloperPlatform.EmailInstrument(email: email, asset: "usdc"))
            }
        }

        @Test
        func `Alternatives read from a stream`() {
            let bytes: [Byte] = "1".utf8.map(Byte.init(bitPattern:))
            let coder = Coinbase.DeveloperPlatform.Alternatives<Swift.Bool>(
                read: { _ in true },
                write: { _ throws(JSON.Error) in .null }
            )
            Self.record("Coinbase.DeveloperPlatform.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try Self.read(bytes.span, by: coder))
                } catch {}
            }
        }
    }
#endif

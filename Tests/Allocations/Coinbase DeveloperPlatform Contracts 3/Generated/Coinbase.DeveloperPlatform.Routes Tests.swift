#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coinbase_DeveloperPlatform_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CoinbaseDeveloperPlatformContracts3.PaymentMethods.List.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts3.PaymentMethods.List.route) }
            Self.record("CoinbaseDeveloperPlatformContracts3.PaymentMethods.Get.route", expected: 2) { Benchmark.consume(CoinbaseDeveloperPlatformContracts3.PaymentMethods.Get.route) }
        }
    }
#endif

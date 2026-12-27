#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Level
    import Testing

    extension Allocations {
        @Test
        func `Level.Amplitude.ratio(_:)`() {
            Self.record("Level.Amplitude.ratio(_:)", expected: 0) { Benchmark.consume(Level.Amplitude.ratio(2.0)) }
        }

        @Test
        func `Level.Power.ratio(_:)`() {
            Self.record("Level.Power.ratio(_:)", expected: 0) { Benchmark.consume(Level.Power.ratio(2.0)) }
        }

        @Test
        func `Level.Amplitude.of(_:against:)`() {
            Self.record("Level.Amplitude.of(_:against:)", expected: 0) {
                Benchmark.consume(Level.Amplitude.of(Level.Power.amount(4.0), against: Level.Power.amount(2.0)))
            }
        }

        @Test
        func `Level.Power.of(_:against:)`() {
            Self.record("Level.Power.of(_:against:)", expected: 0) {
                Benchmark.consume(Level.Power.of(Level.Amplitude.amount(4.0), against: Level.Amplitude.amount(2.0)))
            }
        }

        @Test
        func `Tagged.value(against:)`() {
            Self.record("Tagged::Tagged.value(against: Tagged<Kind, Underlying>) where Kind: Quantity.Kind, Tag == Level.Amplitude, Underlying: FloatingPoint & Numeric.Transcendental", expected: 0) {
                Benchmark.consume(Level.Amplitude.amount(6.0).value(against: Level.Power.amount(2.0)))
            }
            Self.record("Tagged::Tagged.value(against: Tagged<Kind, Underlying>) where Kind: Quantity.Kind, Tag == Level.Power, Underlying: FloatingPoint & Numeric.Transcendental", expected: 0) {
                Benchmark.consume(Level.Power.amount(3.0).value(against: Level.Amplitude.amount(2.0)))
            }
        }

        @Test
        func `Tagged.ratio`() {
            Self.record("Tagged::Tagged.ratio", expected: 0) { Benchmark.consume(Level.Amplitude.amount(6.0).ratio) }
            Self.record("Tagged::Tagged.ratio", expected: 0) { Benchmark.consume(Level.Power.amount(3.0).ratio) }
        }
    }
#endif

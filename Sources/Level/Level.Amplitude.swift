extension Level {
    public enum Amplitude {}
}

extension Level.Amplitude: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Level.Amplitude {
    public typealias Value<Scalar> = Tagged<Level.Amplitude, Scalar>
}

extension Level.Amplitude {
    @inlinable
    public static func ratio<Scalar: FloatingPoint & Exponential.`Protocol`>(_ ratio: Scalar) -> Value<Scalar> {
        amount(20 * Scalar.log10(ratio))
    }

    @inlinable
    public static func of<Kind: Quantity.Kind, Scalar: FloatingPoint & Exponential.`Protocol`>(
        _ value: Tagged<Kind, Scalar>,
        against reference: Tagged<Kind, Scalar>
    ) -> Value<Scalar> {
        ratio(value / reference)
    }
}

extension Level {
    public enum Power {}
}

extension Level.Power: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Level.Power {
    public typealias Value<Scalar> = Tagged<Level.Power, Scalar>
}

extension Level.Power {
    @inlinable
    public static func ratio<Scalar: FloatingPoint & Exponential.`Protocol`>(_ ratio: Scalar) -> Value<Scalar> {
        amount(10 * Scalar.log10(ratio))
    }

    @inlinable
    public static func of<Kind: Quantity.Kind, Scalar: FloatingPoint & Exponential.`Protocol`>(
        _ value: Tagged<Kind, Scalar>,
        against reference: Tagged<Kind, Scalar>
    ) -> Value<Scalar> {
        ratio(value / reference)
    }
}

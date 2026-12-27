public import Numeric
public import Quantity

extension Tagged::Tagged where Tag == Level.Power, Underlying: FloatingPoint & Numeric.Transcendental {
    @inlinable
    public var ratio: Underlying { Underlying._pow(10, underlying / 10) }

    @inlinable
    public func value<Kind: Quantity.Kind>(against reference: Tagged<Kind, Underlying>) -> Tagged<Kind, Underlying> {
        reference * ratio
    }
}

import Testing
@testable import Core

@Test func conversionErrorProvidesReadableDescriptions() {
    let finiteValueError = ConversionError.nonFiniteValue(.infinity)
    let absoluteZeroError = ConversionError.valueBelowAbsoluteZero(-1)

    #expect(finiteValueError.errorDescription == "The value inf is not finite.")
    #expect(absoluteZeroError.errorDescription == "The value -1.0 is below absolute zero.")
}
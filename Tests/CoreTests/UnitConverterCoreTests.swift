import Testing
@testable import Core

@Test func lengthConverterConvertsMetersToCentimeters() throws {
    let converter = LengthConverter()

    let result = try converter.convert(value: 1, from: .meter, to: .centimeter)

    #expect(result == 100)
}

@Test func areaConverterConvertsSquareMetersToSquareCentimeters() throws {
    let converter = AreaConverter()

    let result = try converter.convert(value: 1, from: .squareMeter, to: .squareCentimeter)

    #expect(result == 10_000)
}

@Test func massConverterConvertsGramsToKilograms() throws {
    let converter = MassConverter()

    let result = try converter.convert(value: 1_000, from: .gram, to: .kilogram)

    #expect(result == 1)
}

@Test func speedConverterConvertsMetersPerSecondToKilometersPerHour() throws {
    let converter = SpeedConverter()

    let result = try converter.convert(value: 10, from: .metersPerSecond, to: .kilometersPerHour)

    #expect(abs(result - 36) < 0.0000001)
}

@Test func timeConverterConvertsHoursToMinutes() throws {
    let converter = TimeConverter()

    let result = try converter.convert(value: 2, from: .hour, to: .minute)

    #expect(result == 120)
}

@Test func volumeConverterConvertsLitersToMilliliters() throws {
    let converter = VolumeConverter()

    let result = try converter.convert(value: 1, from: .liter, to: .milliliter)

    #expect(result == 1_000)
}

@Test func nonFiniteValueThrowsConversionError() throws {
    let converter = LengthConverter()

    do {
        _ = try converter.convert(value: .infinity, from: .meter, to: .centimeter)
        #expect(Bool(false), "Expected non-finite values to throw")
    } catch let error as ConversionError {
        if case .nonFiniteValue(let value) = error {
            #expect(value.isInfinite)
        } else {
            #expect(Bool(false), "Expected nonFiniteValue error")
        }
    }
}
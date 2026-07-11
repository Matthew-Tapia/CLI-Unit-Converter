import Testing
@testable import Core

@Test func temperatureConverterConvertsCelsiusToFahrenheit() throws {
    let converter = TemperatureConverter()

    let result = try converter.convert(value: 0, from: .celsius, to: .fahrenheit)

    #expect(abs(result - 32) < 0.0000001)
}

@Test func temperatureBelowAbsoluteZeroThrowsConversionError() throws {
    let converter = TemperatureConverter()

    do {
        _ = try converter.convert(value: -1, from: .kelvin, to: .celsius)
        #expect(Bool(false), "Expected below-absolute-zero values to throw")
    } catch let error as ConversionError {
        if case .valueBelowAbsoluteZero(let value) = error {
            #expect(value == -1)
        } else {
            #expect(Bool(false), "Expected valueBelowAbsoluteZero error")
        }
    }
}
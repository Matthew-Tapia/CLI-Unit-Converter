//
//  Temperature.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

public enum TemperatureUnit: String, CaseIterable, UnitConvertible {
    case celsius = "C"
    case fahrenheit = "F"
    case kelvin = "K"

    // We use a dummy conversion factor here because temperature conversion requires more than a simple multiplication factor.
    // The actual conversion logic is handled in the converter struct.
    public var baseUnitConversionFactor: Double {
        switch self {
            case .celsius: return 1
            case .fahrenheit: return 1
            case .kelvin: return 1
        }
    }
}

public struct TemperatureConverter: Converter {
    public typealias UnitType = TemperatureUnit
    
    public init() {}

    public func convert(value: Double, from: TemperatureUnit, to: TemperatureUnit) throws -> Double {
        guard value.isFinite else {
            throw ConversionError.nonFiniteValue(value)
        }
        
        if from == .kelvin && value < 0 {
            throw ConversionError.valueBelowAbsoluteZero(value)
        }
        
        
        if from == to { return value }

        // Convert source value to Celsius as the intermediate base.
        let celsiusValue: Double
        switch from {
            case .celsius:
                celsiusValue = value
            case .fahrenheit:
                celsiusValue = (value - 32) * 5.0 / 9.0
            case .kelvin:
                celsiusValue = value - 273.15
        }

        // Convert from Celsius to the target unit.
        switch to {
            case .celsius:
                return celsiusValue
            case .fahrenheit:
                return (celsiusValue * 9.0 / 5.0) + 32
            case .kelvin:
                return celsiusValue + 273.15
        }
    }
}
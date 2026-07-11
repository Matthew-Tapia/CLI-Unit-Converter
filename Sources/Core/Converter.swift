//
//  Converter.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

// Protocol for all Unit Converters

public protocol UnitConvertible {
    var baseUnitConversionFactor: Double { get }
}

public protocol Converter {
    associatedtype UnitType: UnitConvertible
}

public extension Converter {
    func convert(value: Double, from: UnitType, to: UnitType) throws -> Double {
        guard value.isFinite else {
            throw ConversionError.nonFiniteValue(value)
        }

        return value * from.baseUnitConversionFactor / to.baseUnitConversionFactor
    }
}

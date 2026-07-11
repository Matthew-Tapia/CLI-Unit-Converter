//
//  Length.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

public enum LengthUnit: String, CaseIterable, UnitConvertible {
    case millimeter = "mm"
    case centimeter = "cm"
    case meter = "m"
    case kilometer = "km"
    case inch = "in"
    case foot = "ft"
    case yard = "yd"
    case mile = "mi"
    case chain = "ch"
    case furlong = "fur"
    case nauticalMile = "nmi"
    case astronomicalUnit = "au"
    case parsec = "pc"
    case lightSecond = "ls"
    case lightMinute = "lm"
    case lightYear = "ly"
    
    // Meter as base unit
    public var baseUnitConversionFactor: Double {
        switch self {
            case .millimeter: return 0.001
            case .centimeter: return 0.01
            case .meter: return 1
            case .kilometer: return 1000
            case .inch: return 0.0254
            case .foot: return 0.3048
            case .yard: return 0.9144
            case .mile: return 1609.34
            case .chain: return 20.1168
            case .furlong: return 201.168
            case .nauticalMile: return 1852
            case .astronomicalUnit: return 1.495978707e11
            case .parsec: return 3.085677581e16
            case .lightSecond: return 2.99792458e8
            case .lightMinute: return 1.798754748e10
            case .lightYear: return 9.4607e15
        }
    }
}

public struct LengthConverter: Converter {
    public typealias UnitType = LengthUnit

    public init() {}
}

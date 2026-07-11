//
//  Area.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

public enum AreaUnit: String, CaseIterable, UnitConvertible {
    case squareMillimeter = "mm²"
    case squareCentimeter = "cm²"
    case squareMeter = "m²"
    case squareKilometer = "km²"
    case squareInch = "in²"
    case squareFoot = "ft²"
    case squareYard = "yd²"
    case squareMile = "mi²"
    case acre = "ac"
    case hectare = "ha"
    case squareRod = "rd²"
    case barn = "b"

    // Square meter as base unit
    public var baseUnitConversionFactor: Double {
        switch self {
            case .squareMillimeter: return 0.000001
            case .squareCentimeter: return 0.0001
            case .squareMeter: return 1
            case .squareKilometer: return 1_000_000
            case .squareInch: return 0.00064516
            case .squareFoot: return 0.092903
            case .squareYard: return 0.836127
            case .squareMile: return 2_589_988.11
            case .acre: return 4046.8564224
            case .hectare: return 10000
            case .squareRod: return 25.29285264
            case .barn: return 1e-28
        }
    }
}

public struct AreaConverter: Converter {
    public typealias UnitType = AreaUnit

    public init() {}
}
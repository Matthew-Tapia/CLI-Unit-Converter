//
//  Volume.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

public enum VolumeUnit: String, CaseIterable, UnitConvertible {
    case milliliter = "ml"
    case liter = "l"
    case cubicMeter = "m³"
    case fluidOunce = "fl oz"
    case tablespoon = "tbsp"
    case teaspoon = "tsp"
    case cup = "cup"
    case gill = "gi"
    case pint = "pt"
    case quart = "qt"
    case gallon = "gal"
    case barrel = "bbl"
    case cubicInch = "in³"
    case cubicFoot = "ft³"
    case cubicYard = "yd³"
    
    // Liter as base unit
    public var baseUnitConversionFactor: Double {
        switch self {
            case .milliliter: return 0.001
            case .liter: return 1
            case .cubicMeter: return 1000
            case .fluidOunce: return 0.0295735
            case .tablespoon: return 0.0147868
            case .teaspoon: return 0.00492892
            case .cup: return 0.24
            case .gill: return 0.118294
            case .pint: return 0.473176
            case .quart: return 0.946353
            case .gallon: return 3.785412
            case .barrel: return 158.987294928
            case .cubicInch: return 0.0163871
            case .cubicFoot: return 28.3168482
            case .cubicYard: return 764.554857984
        }
    }
}

public struct VolumeConverter: Converter {
    public typealias UnitType = VolumeUnit
    
    public init() {}
}

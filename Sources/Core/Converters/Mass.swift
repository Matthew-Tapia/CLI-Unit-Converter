//
//  Mass.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//
public enum MassUnit: String, CaseIterable, UnitConvertible {
    case milligram = "mg"
    case gram = "g"
    case kilogram = "kg"
    case tonne = "t"
    case ounce = "oz"
    case pound = "lb"
    case stone = "st"
    case carat = "ct"
    case grain = "gr"
    case slug = "slug"
    
    // Gram as base unit
    public var baseUnitConversionFactor: Double {
        switch self {
            case .milligram: return 0.001
            case .gram: return 1
            case .kilogram: return 1000
            case .tonne: return 1000000
            case .ounce: return 28.3495
            case .pound: return 453.592
            case .stone: return 6350.29318
            case .carat: return 0.2
            case .grain: return 0.06479891
            case .slug: return 14593.90294
        }
    }
}

public struct MassConverter: Converter {
    public typealias UnitType = MassUnit
    
    public init() {}
}

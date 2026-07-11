//
//  Time.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

public enum TimeUnit: String, CaseIterable, UnitConvertible {
    case millisecond = "ms"
    case second = "s"
    case minute = "min"
    case hour = "h"
    case day = "d"
    case siderealDay = "sd"
    case week = "wk"
    case fortnight = "fn"
    case month = "mo"
    case year = "yr"
    case julianYear = "jyr"
    case decade = "dec"
    case century = "c"
    case millennium = "k"
    case shake = "shake"

    // Second as base unit
    public var baseUnitConversionFactor: Double {
        switch self {
            case .millisecond: return 0.001
            case .second: return 1
            case .minute: return 60
            case .hour: return 3600
            case .day: return 86400
            case .siderealDay: return 86164.0905
            case .week: return 604800
            case .fortnight: return 1209600
            case .month: return 2629746 // Average month in seconds (30.44 days)
            case .year: return 31556952 // Average year in seconds (365.24 days)
            case .julianYear: return 31557600
            case .decade: return 315569520
            case .century: return 3155695200
            case .millennium: return 31556952000
            case .shake: return 1e-8
        }
    }
}

public struct TimeConverter: Converter {
    public typealias UnitType = TimeUnit

    public init() {}
}
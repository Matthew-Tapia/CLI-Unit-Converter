//
//  Speed.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

public enum SpeedUnit: String, CaseIterable, UnitConvertible {
    case metersPerSecond = "m/s"
    case kilometersPerHour = "km/h"
    case milesPerHour = "mph"
    case feetPerSecond = "ft/s"
    case knot = "kn"
    case mach = "Ma"
    case speedOfLight = "c"

    // Meters per second as base unit
    public var baseUnitConversionFactor: Double {
        switch self {
            case .metersPerSecond: return 1
            case .kilometersPerHour: return 1.0 / 3.6
            case .milesPerHour: return 0.44704
            case .feetPerSecond: return 0.3048
            case .knot: return 0.514444
            case .mach: return 340.29
            case .speedOfLight: return 299792458
        }
    }
}

public struct SpeedConverter: Converter {
    public typealias UnitType = SpeedUnit

    public init() {}
}
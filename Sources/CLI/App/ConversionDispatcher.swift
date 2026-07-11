import Core

enum ConversionDispatcher {
    static func convert(value: Double, category: ConversionCategory, fromIndex: Int, toIndex: Int) throws -> Double {
        switch category {
        case .length:
            return try LengthConverter().convert(
                value: value,
                from: Array(LengthUnit.allCases)[fromIndex],
                to: Array(LengthUnit.allCases)[toIndex]
            )

        case .mass:
            return try MassConverter().convert(
                value: value,
                from: Array(MassUnit.allCases)[fromIndex],
                to: Array(MassUnit.allCases)[toIndex]
            )

        case .temperature:
            return try TemperatureConverter().convert(
                value: value,
                from: Array(TemperatureUnit.allCases)[fromIndex],
                to: Array(TemperatureUnit.allCases)[toIndex]
            )

        case .area:
            return try AreaConverter().convert(
                value: value,
                from: Array(AreaUnit.allCases)[fromIndex],
                to: Array(AreaUnit.allCases)[toIndex]
            )

        case .volume:
            return try VolumeConverter().convert(
                value: value,
                from: Array(VolumeUnit.allCases)[fromIndex],
                to: Array(VolumeUnit.allCases)[toIndex]
            )

        case .speed:
            return try SpeedConverter().convert(
                value: value,
                from: Array(SpeedUnit.allCases)[fromIndex],
                to: Array(SpeedUnit.allCases)[toIndex]
            )

        case .time:
            return try TimeConverter().convert(
                value: value,
                from: Array(TimeUnit.allCases)[fromIndex],
                to: Array(TimeUnit.allCases)[toIndex]
            )
        }
    }

    static func unitLabels(for category: ConversionCategory) -> [String] {
        switch category {
        case .length:
            return LengthUnit.allCases.map { $0.rawValue }
        case .mass:
            return MassUnit.allCases.map { $0.rawValue }
        case .temperature:
            return TemperatureUnit.allCases.map { $0.rawValue }
        case .area:
            return AreaUnit.allCases.map { $0.rawValue }
        case .volume:
            return VolumeUnit.allCases.map { $0.rawValue }
        case .speed:
            return SpeedUnit.allCases.map { $0.rawValue }
        case .time:
            return TimeUnit.allCases.map { $0.rawValue }
        }
    }
}
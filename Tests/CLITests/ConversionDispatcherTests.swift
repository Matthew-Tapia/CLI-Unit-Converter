import Testing
@testable import UnitConverter
import Core

@Test func conversionDispatcherProvidesUnitLabelsForEveryCategory() {
    for category in ConversionCategory.allCases {
        let labels = ConversionDispatcher.unitLabels(for: category)
        #expect(!labels.isEmpty)
    }
}

@Test func conversionDispatcherConvertsLengthMetersToFeet() throws {
    let labels = ConversionDispatcher.unitLabels(for: .length)

    let fromIndex = try #require(labels.firstIndex(of: "m"))
    let toIndex = try #require(labels.firstIndex(of: "ft"))

    let result = try ConversionDispatcher.convert(
        value: 1,
        category: .length,
        fromIndex: fromIndex,
        toIndex: toIndex
    )

    #expect(abs(result - 3.280839895) < 0.000001)
}

@Test func conversionDispatcherConvertsTemperatureCelsiusToFahrenheit() throws {
    let labels = ConversionDispatcher.unitLabels(for: .temperature)

    let fromIndex = try #require(labels.firstIndex(of: "C"))
    let toIndex = try #require(labels.firstIndex(of: "F"))

    let result = try ConversionDispatcher.convert(
        value: 100,
        category: .temperature,
        fromIndex: fromIndex,
        toIndex: toIndex
    )

    #expect(abs(result - 212) < 0.0000001)
}

@Test func conversionDispatcherPropagatesAbsoluteZeroError() throws {
    let labels = ConversionDispatcher.unitLabels(for: .temperature)

    let fromIndex = try #require(labels.firstIndex(of: "K"))
    let toIndex = try #require(labels.firstIndex(of: "C"))

    do {
        _ = try ConversionDispatcher.convert(
            value: -1,
            category: .temperature,
            fromIndex: fromIndex,
            toIndex: toIndex
        )

        Issue.record("Expected valueBelowAbsoluteZero error")
    } catch let error as ConversionError {
        if case .valueBelowAbsoluteZero(let value) = error {
            #expect(value == -1)
        } else {
            Issue.record("Expected valueBelowAbsoluteZero error")
        }
    }
}

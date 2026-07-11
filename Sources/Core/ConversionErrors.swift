//
//  ConversionErrors.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

import Foundation

public enum ConversionError: Error {
    case nonFiniteValue(Double)
    case valueBelowAbsoluteZero(Double)
}

extension ConversionError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .nonFiniteValue(let value):
            return "The value \(value) is not finite."
        case .valueBelowAbsoluteZero(let value):
            return "The value \(value) is below absolute zero."
        }
    }
}
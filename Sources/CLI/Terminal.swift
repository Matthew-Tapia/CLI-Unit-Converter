//
//  Terminal.swift
//  UnitConverter
//
//  Created by Matthew Tapia on 7/11/26.
//

import Foundation
import Darwin

enum TerminalKey {
    case up
    case down
    case left
    case right
    case enter
    case escape
    case character(Character)
    case unknown
}

final class Terminal {
    private var originalTermios = termios()
    private var isRawModeEnabled = false

    func enableRawMode() {
        guard !isRawModeEnabled else { return }
        guard tcgetattr(STDIN_FILENO, &originalTermios) == 0 else { return }

        var raw = originalTermios

        raw.c_lflag &= ~(UInt(ICANON) | UInt(ECHO))
        raw.c_cc.0 = 0 // VMIN
        raw.c_cc.1 = 1 // VTIME

        guard tcsetattr(
            STDIN_FILENO,
            TCSAFLUSH,
            &raw
        ) == 0 else { return }

        isRawModeEnabled = true
    }

    func disableRawMode() {
        guard isRawModeEnabled else { return }

        _ = tcsetattr(
            STDIN_FILENO,
            TCSAFLUSH,
            &originalTermios
        )

        isRawModeEnabled = false
    }

    deinit {
        disableRawMode()
        showCursor()
    }

    func clearScreen() {
        print("\u{001B}[2J\u{001B}[H", terminator: "")
        fflush(stdout)
    }

    func hideCursor() {
        print("\u{001B}[?25l", terminator: "")
        fflush(stdout)
    }

    func showCursor() {
        print("\u{001B}[?25h", terminator: "")
        fflush(stdout)
    }

    func readKey() -> TerminalKey {
        guard let firstByte = readByte() else { return .unknown }

        if firstByte == 0x1B {
            guard let secondByte = readByte() else { return .escape }

            guard secondByte == 0x5B else {
                return .escape
            }

            guard let thirdByte = readByte() else { return .escape }

            switch thirdByte {
            case 0x41:
                return .up
            case 0x42:
                return .down
            case 0x43:
                return .right
            case 0x44:
                return .left
            default:
                return .unknown
            }
        }

        if firstByte == 0x0D || firstByte == 0x0A {
            return .enter
        }

        let scalar = UnicodeScalar(firstByte)
        return .character(Character(scalar))
    }

    private func readByte() -> UInt8? {
        var byte: UInt8 = 0
        let result = read(STDIN_FILENO, &byte, 1)

        guard result == 1 else { return nil }
        return byte
    }
}
import Figlet
import Core
import Foundation

final class ConversionApp {
    private let terminal: Terminal
    private let menuRenderer: SelectMenu

    init() {
        let terminal = Terminal()
        self.terminal = terminal
        self.menuRenderer = SelectMenu(terminal: terminal)
    }

    func run() {
        defer {
            terminal.disableRawMode()
            terminal.showCursor()
        }

        terminal.hideCursor()

        categoryLoop: while true {
            terminal.clearScreen()
            print()
            Figlet.say("Unit Converter")
            print()

            guard let category = selectCategory() else {
                break
            }

            fromLoop: while true {
                guard let fromIndex = selectUnitIndex(title: "Choose the unit you are converting from", category: category) else {
                    continue categoryLoop
                }

                toLoop: while true {
                    guard let toIndex = selectUnitIndex(title: "Choose the unit you are converting to", category: category) else {
                        continue fromLoop
                    }

                    let value = promptForValue(category: category)

                    do {
                        let result = try convert(value: value, category: category, fromIndex: fromIndex, toIndex: toIndex)
                        let resultMessage = resultDisplayMessage(value: value, category: category, fromIndex: fromIndex, toIndex: toIndex, result: result)

                        guard let shouldConvertAgain = selectRepeatChoice(resultMessage: resultMessage) else {
                            return
                        }

                        if shouldConvertAgain {
                            continue categoryLoop
                        }

                        return
                    } catch {
                        let errorMessage = errorDisplay(error)

                        guard let shouldConvertAgain = selectRepeatChoice(resultMessage: errorMessage) else {
                            return
                        }

                        if shouldConvertAgain {
                            continue categoryLoop
                        }

                        return
                    }
                }
            }
        }
    }

    private func selectCategory() -> ConversionCategory? {
        let items = ConversionCategory.allCases.map { MenuItem(title: $0.rawValue, value: $0) }

        return menuRenderer.select(
            title: "Select a unit type",
            subtitle: "Use ↑ ↓ and press Enter. Esc exits.",
            items: items
        )
    }

    private func selectUnitIndex(title: String, category: ConversionCategory) -> Int? {
        var options = unitLabels(for: category).enumerated().map { index, label in
            MenuItem(title: label, value: index)
        }

        options.insert(MenuItem(title: "Back", value: -1), at: 0)

        let selectedIndex = menuRenderer.select(
            title: title,
            subtitle: "Use ↑ ↓ and press Enter. Esc goes back.",
            items: options
        )

        return selectedIndex == -1 ? nil : selectedIndex
    }

    private func selectRepeatChoice(resultMessage: String) -> Bool? {
        let items = [
            MenuItem(title: "Convert again", value: true),
            MenuItem(title: "Exit", value: false)
        ]

        return menuRenderer.select(
            title: "What would you like to do next?",
            subtitle: "Use ↑ ↓ and press Enter.",
            items: items,
            headerLines: [resultMessage]
        )
    }

    private func promptForValue(category: ConversionCategory) -> Double {
        while true {
            terminal.disableRawMode()
            defer { terminal.enableRawMode() }

            print()
            print("Enter a value for \(category.rawValue):", terminator: " ")

            guard let input = readLine() else {
                continue
            }

            guard let value = Double(input), value.isFinite else {
                print("Please enter a finite number.")
                continue
            }

            return value
        }
    }

    private func resultDisplayMessage(value: Double, category: ConversionCategory, fromIndex: Int, toIndex: Int, result: Double) -> String {
        let units = unitLabels(for: category)
        return "\(value) \(units[fromIndex]) is equal to \(result) \(units[toIndex])"
    }

    private func errorDisplay(_ error: Error) -> String {
        terminal.disableRawMode()
        terminal.clearScreen()

        if let localizedError = error as? LocalizedError, let message = localizedError.errorDescription {
            return message
        } else {
            return error.localizedDescription
        }
    }

    private func convert(value: Double, category: ConversionCategory, fromIndex: Int, toIndex: Int) throws -> Double {
        try ConversionDispatcher.convert(value: value, category: category, fromIndex: fromIndex, toIndex: toIndex)
    }

    private func unitLabels(for category: ConversionCategory) -> [String] {
        ConversionDispatcher.unitLabels(for: category)
    }
}
import Figlet

final class SelectMenu {
    private let terminal: Terminal

    init(terminal: Terminal) {
        self.terminal = terminal
    }

    func select<Value>(title: String, subtitle: String, items: [MenuItem<Value>], headerLines: [String] = []) -> Value? {
        guard !items.isEmpty else { return nil }

        terminal.enableRawMode()
        terminal.hideCursor()
        defer {
            terminal.disableRawMode()
            terminal.showCursor()
        }

        var selectedIndex = 0

        while true {
            terminal.clearScreen()
            print()
            Figlet.say("Unit Converter")
            print()

            for line in headerLines {
                print(line)
            }

            if !headerLines.isEmpty {
                print()
            }

            print(title)
            print(subtitle)
            print()

            for (index, item) in items.enumerated() {
                let marker = index == selectedIndex ? ">" : " "
                print("\(marker) \(item.title)")
            }

            switch terminal.readKey() {
            case .up:
                selectedIndex = (selectedIndex - 1 + items.count) % items.count
            case .down:
                selectedIndex = (selectedIndex + 1) % items.count
            case .enter:
                return items[selectedIndex].value
            case .escape:
                return nil
            case .left, .right, .character(_), .unknown:
                continue
            }
        }
    }
}
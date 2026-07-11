# Unit Converter CLI

A fast, keyboard-driven unit converter built with Swift.

This project includes:
- An interactive terminal app with arrow-key navigation
- A reusable Core conversion module
- Test coverage for both conversion logic and CLI dispatch behavior

## Features

- Interactive menus for unit category, source unit, and target unit
- Arrow key controls for navigation
- Support for these categories:
  - Length
  - Mass
  - Temperature
  - Area
  - Volume
  - Speed
  - Time
- Conversion validation and error handling (including absolute-zero checks)
- Modular architecture with separate CLI and Core layers

## Tech Stack

- Swift 6.3
- Swift Package Manager
- Testing framework: `Testing`
- Dependencies:
  - Figlet (banner rendering)

## Project Structure

```text
Sources/
  CLI/
    Main.swift
    Terminal.swift
    App/
      ConversionApp.swift
      ConversionCategory.swift
      ConversionDispatcher.swift
    UI/
      MenuItem.swift
      SelectMenu.swift
  Core/
    ConversionErrors.swift
    Converter.swift
    Converters/
      Area.swift
      Length.swift
      Mass.swift
      Speed.swift
      Temperature.swift
      Time.swift
      Volume.swift

Tests/
  CoreTests/
  CLITests/
```

## Getting Started

### Requirements

- macOS (recommended for current terminal behavior)
- Swift 6.3 or newer

### Build

```bash
swift build
```

### Run

```bash
swift run UnitConverter
```

## How to Use

1. Launch the app.
2. Select a unit category.
3. Choose the "from" unit.
4. Choose the "to" unit.
5. Enter a numeric value.
6. Review the result and choose:
   - Convert again
   - Exit

## Keyboard Controls

- Up/Down arrows: move selection
- Enter: select highlighted option
- Esc: back or exit (depending on screen)

## Testing

Run all tests:

```bash
swift test
```

Run only Core tests:

```bash
swift test --filter CoreTests
```

Run only CLI tests:

```bash
swift test --filter CLITests
```

## Design Notes

- Core conversion math and error types live in `Sources/Core`.
- CLI rendering and input handling live in `Sources/CLI`.
- Terminal raw mode is enabled for menu input and safely restored on exit.
- Temperature conversions use custom logic rather than a simple factor model.

## Roadmap Ideas

- Add formatting options for decimal precision
- Add command-line flags for non-interactive usage
- Add snapshot-style tests for menu rendering
- Add CI workflow for automatic test runs


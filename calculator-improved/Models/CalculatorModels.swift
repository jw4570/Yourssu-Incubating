import Foundation

enum CalculatorOperator {
    case add
    case subtract
    case multiply
    case divide
    case modulo

    var displaySymbol: String {
        switch self {
        case .add:
            return "+"

        case .subtract:
            return "-"

        case .multiply:
            return "×"

        case .divide:
            return "÷"

        case .modulo:
            return "%"
        }
    }

    func calculate(
        lhs: CalculatorValue,
        rhs: CalculatorValue
    ) throws -> CalculatorValue {
        switch self {
        case .add:
            return CalculatorValue(
                lhs.value + rhs.value
            )

        case .subtract:
            return CalculatorValue(
                lhs.value - rhs.value
            )

        case .multiply:
            return CalculatorValue(
                lhs.value * rhs.value
            )

        case .divide:
            guard rhs.value != 0 else {
                throw CalculatorError.divisionByZero
            }

            return CalculatorValue(
                lhs.value / rhs.value
            )

        case .modulo:
            guard rhs.value != 0 else {
                throw CalculatorError.divisionByZero
            }

            return CalculatorValue(
                lhs.value.truncatingRemainder(
                    dividingBy: rhs.value
                )
            )
        }
    }
}

enum CalculatorError: Error, LocalizedError {
    case divisionByZero
    case notInfinite
    
    var errorDescription: String? {
        switch self {
        case .divisionByZero:
            return "0으로 나눌 수 없습니다."
        case .notInfinite:
            return "오류"
        }
    }
}

struct CalculatorValue {
    let value: Double

    init(_ value: Double) {
        self.value = value
    }

    init?(displayValue: String) {
        guard let value = Double(displayValue) else {
            return nil
        }

        self.value = value
    }

    var displayValue: String {
        get throws {
            guard value.isFinite else {
                throw CalculatorError.notInfinite
            }
            
            if value == value.rounded(),
               value >= Double(Int.min),
               value <= Double(Int.max) {
                return String(Int(value))
            }
            
            return String(
                format: "%.10g",
                value
            )
        }
    }
}

struct Calculator {
    private enum InputPhase {
        case enteringFirstNumber
        case waitingForSecondNumber
        case enteringSecondNumber
        case showingResult
    }

    private(set) var displayValue = "0"

    private var firstValue: CalculatorValue?
    private var selectedOperator: CalculatorOperator?
    private var phase: InputPhase = .enteringFirstNumber

    mutating func inputNumber(_ value: String) {
        guard value == "." || value.allSatisfy(\.isNumber) else {
            return
        }

        switch phase {
        case .enteringFirstNumber:
            appendNumber(value)

        case .waitingForSecondNumber:
            displayValue = value == "." ? "0." : value
            phase = .enteringSecondNumber

        case .enteringSecondNumber:
            appendNumber(value)

        case .showingResult:
            clearCalculation()
            appendNumber(value)
        }
    }

    mutating func inputOperation(
        _ operation: CalculatorOperator
    ) {
        guard let value = CalculatorValue(
            displayValue: displayValue
        ) else {
            return
        }

        firstValue = value
        selectedOperator = operation
        phase = .waitingForSecondNumber
    }

    mutating func calculate() {
        guard
            phase == .enteringSecondNumber,
            let firstValue,
            let selectedOperator,
            let secondValue = CalculatorValue(
                displayValue: displayValue
            )
        else {
            return
        }

        do {
            let result = try selectedOperator.calculate(
                lhs: firstValue,
                rhs: secondValue
            )

            displayValue = try result.displayValue
        } catch {
            displayValue = error.localizedDescription
        }
        resetOperation()
        phase = .showingResult
    }

    mutating func clearCalculation() {
        firstValue = nil
        selectedOperator = nil
        phase = .enteringFirstNumber

        displayValue = "0"
    }
    
    mutating func appendNumber(_ value: String) {
        if value == ".", displayValue.contains(".") {
            return
        }

        if displayValue == "0", value != "." {
            displayValue = value
        } else {
            displayValue += value
        }
    }

    mutating func resetOperation() {
        firstValue = nil
        selectedOperator = nil
    }
}

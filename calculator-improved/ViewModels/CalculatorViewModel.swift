import Foundation

@Observable
final class CalculatorViewModel {
    enum Input {
        case clear
        case operation(CalculatorOperator)
        case calculate
        case dot
        case number(String)
    }

    struct Output {
        var displayValue: String = "0"
    }

    private(set) var output = Output()

    private var calculator: Calculator

    init(
        calculator: Calculator = Calculator()
    ) {
        self.calculator = calculator
    }

    @discardableResult
    func transform(input: Input) -> Output {
        switch input {
        case .clear:
            calculator.clearCalculation()
        case .operation(let operation):
            calculator.inputOperation(operation)
        case .calculate:
            calculator.calculate()
        case .dot:
            calculator.inputNumber(".")
        case .number(let value):
            calculator.inputNumber(value)
        }

        output.displayValue = calculator.displayValue
        return output
    }
}

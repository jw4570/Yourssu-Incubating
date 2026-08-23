import SwiftUI

struct CalculatorView: View {
    @State private var viewModel = CalculatorViewModel()
    
    var body: some View {
        VStack {
            header
            outputBox
            Spacer()
            inputBox
        }
        .padding()
        .background(Color.black)
    }

    @ViewBuilder
    private var header : some View {
        VStack {
            Text("Calculator")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(Color.white)
        }
        .padding(.top, 10)
        Divider()
            .frame(height: 1)
            .overlay(Color.white)
    }
    
    private var outputBox: some View {
        VStack {
            Spacer()
            HStack {
                Text(viewModel.output.displayValue)
                    .lineLimit(1)
                    .font(.system(size: 40))
                    .foregroundStyle(Color.white)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.horizontal, 10)
            Spacer()
        }
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray300, lineWidth: 1)
        }
        .padding(.horizontal, 15)
        .padding(.top, 30)
        .padding(.bottom, 50)
    }
    
    enum CalculatorButtonsDisplay: String {
        case add = "+"
        case subtract = "-"
        case multiply = "×"
        case divide = "÷"
        case modulo = "%"
        case calculate = "="
        case clear = "C"
        
        case dot = "."
        
        case zero = "0"
        case nine = "9"
        case eight = "8"
        case seven = "7"
        case six = "6"
        case five = "5"
        case four = "4"
        case three = "3"
        case two = "2"
        case one = "1"
    }
    
    private var inputBox: some View {
        VStack {
            HStack {
                button(.clear, Color.calGray800, Color.white) {
                    viewModel.transform(input: .clear)
                }
                button(.modulo, Color.calGray800, Color.white) {
                    viewModel.transform(input: .operation(.modulo))
                }
                button(.divide, Color.calGray800, Color.white) {
                    viewModel.transform(input: .operation(.divide))
                }
            }
            HStack {
                button(.nine, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("9"))
                }
                button(.eight, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("8"))
                }
                button(.seven, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("7"))
                }
                button(.multiply, Color.calOrange, Color.white) {
                    viewModel.transform(input: .operation(.multiply))
                }
            }
            HStack {
                button(.six, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("6"))
                }
                button(.five, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("5"))
                }
                button(.four, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("4"))
                }
                button(.subtract, Color.calOrange, Color.white) {
                    viewModel.transform(input: .operation(.subtract))
                }
            }
            HStack {
                button(.three, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("3"))
                }
                button(.two, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("2"))
                }
                button(.one, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("1"))
                }
                button(.add, Color.calOrange, Color.white) {
                    viewModel.transform(input: .operation(.add))
                }
            }
            HStack {
                button(.zero, Color.calGray300, Color.black) {
                    viewModel.transform(input: .number("0"))
                }
                button(.dot, Color.calGray300, Color.black) {
                    viewModel.transform(input: .dot)
                }
                button(.calculate, Color.calOrange, Color.white) {
                    viewModel.transform(input: .calculate)
                }
            }
        }
        .padding(.bottom, 10)
    }
    
    @ViewBuilder
    private func button(
        _ display: CalculatorButtonsDisplay,
        _ backColor: Color = .blue,
        _ textColor: Color = .black,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Text(display.rawValue)
                .foregroundStyle(textColor)
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(backColor)
                }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CalculatorView()
}

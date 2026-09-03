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
            ScrollView(.horizontal) {
                Text(viewModel.output.displayValue)
                    .lineLimit(1)
                    .font(.system(size: 40))
                    .foregroundStyle(Color.white)
            }
            .defaultScrollAnchor(.trailing)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 10)
            .scrollBounceBehavior(.basedOnSize, axes: .horizontal)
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

    private enum CalculatorButtonsDisplay: String {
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

        var input: CalculatorViewModel.Input {
            switch self {
            case .add:
                return .operation(.add)
            case .subtract:
                return .operation(.subtract)
            case .multiply:
                return .operation(.multiply)
            case .divide:
                return .operation(.divide)
            case .modulo:
                return .operation(.modulo)
            case .calculate:
                return .calculate
            case .clear:
                return .clear
            case .dot:
                return .dot
            default:
                return .number(self.rawValue)
            }
        }
    }

    private var inputBox: some View {
        VStack {
            HStack {
                button(.clear, .gray800)
                button(.modulo, .gray800)
                button(.divide, .gray800)
            }
            HStack {
                button(.nine, .gray300)
                button(.eight, .gray300)
                button(.seven, .gray300)
                button(.multiply, .orange)
            }
            HStack {
                button(.six, .gray300)
                button(.five, .gray300)
                button(.four, .gray300)
                button(.subtract, .orange)
            }
            HStack {
                button(.three, .gray300)
                button(.two, .gray300)
                button(.one, .gray300)
                button(.add, .orange)
            }
            HStack {
                button(.zero, .gray300)
                button(.dot, .gray300)
                button(.calculate, .orange)
            }
        }
        .padding(.bottom, 10)
    }

    private enum buttonColor {
        case gray300
        case gray800
        case orange

        var color: Color {
            switch self {
            case .gray300:
                return Color.black
            case .gray800, .orange:
                return Color.white
            }
        }

        var backColor: Color {
            switch self {
            case .gray300:
                return Color.gray300
            case .gray800:
                return Color.gray800
            case .orange:
                return Color.orange500
            }
        }
    }

    @ViewBuilder
    private func button(
        _ display: CalculatorButtonsDisplay,
        _ colorType: buttonColor = .gray300
    ) -> some View {
        Button {
            viewModel.transform(input: display.input)
        } label: {
            Text(display.rawValue)
                .foregroundStyle(colorType.color)
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(colorType.backColor)
                }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CalculatorView()
}

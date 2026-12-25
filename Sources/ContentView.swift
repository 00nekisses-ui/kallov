import SwiftUI

struct ContentView: View {
    @State private var display = "0"
    @State private var previousValue: Double? = nil
    @State private var currentOperation: String? = nil
    @State private var isNewNumber = true

    let buttons: [[String]] = [
        ["AC", "±", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "−"],
        ["1", "2", "3", "+"],
        ["0", ".", "="]
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 12) {
                Spacer()
                HStack {
                    Spacer()
                    Text(display)
                        .font(.system(size: 72, weight: .light))
                        .foregroundColor(.white)
                        .minimumScaleFactor(0.4)
                        .lineLimit(1)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 12)

                ForEach(buttons, id: \.self) { row in
                    HStack(spacing: 12) {
                        ForEach(row, id: \.self) { btn in
                            Button(action: { tap(btn) }) {
                                Text(btn)
                                    .font(.system(size: 32, weight: .medium))
                                    .frame(width: btn == "0" ? 160 : 76, height: 76)
                                    .background(buttonColor(btn))
                                    .foregroundColor(.white)
                                    .cornerRadius(38)
                            }
                        }
                    }
                }
            }
            .padding(.bottom, 24)
        }
    }

    func buttonColor(_ btn: String) -> Color {
        if ["AC", "±", "%"].contains(btn) { return .gray }
        if ["÷", "×", "−", "+", "="].contains(btn) { return .orange }
        return Color(.darkGray)
    }

    func tap(_ btn: String) {
        switch btn {
        case "AC":
            display = "0"; previousValue = nil; currentOperation = nil; isNewNumber = true
        case "±":
            if let v = Double(display) { display = format(-v) }
        case "%":
            if let v = Double(display) { display = format(v / 100) }
        case "÷", "×", "−", "+":
            previousValue = Double(display)
            currentOperation = btn
            isNewNumber = true
        case "=":
            guard let prev = previousValue, let op = currentOperation, let cur = Double(display) else { return }
            let result: Double
            switch op {
            case "÷": result = cur == 0 ? 0 : prev / cur
            case "×": result = prev * cur
            case "−": result = prev - cur
            case "+": result = prev + cur
            default: result = cur
            }
            display = format(result)
            previousValue = nil; currentOperation = nil; isNewNumber = true
        case ".":
            if isNewNumber { display = "0."; isNewNumber = false }
            else if !display.contains(".") { display += "." }
        default:
            if isNewNumber { display = btn; isNewNumber = false }
            else { display = display == "0" ? btn : display + btn }
        }
    }

    func format(_ v: Double) -> String {
        if v.truncatingRemainder(dividingBy: 1) == 0 && abs(v) < 1e15 {
            return String(format: "%.0f", v)
        }
        return String(v)
    }
}

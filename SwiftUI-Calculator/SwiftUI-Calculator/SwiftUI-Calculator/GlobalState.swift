//
//  GlobalState.swift
//  SwiftUI-Calculator
//
//  Created by Juanzel Staton on 12/4/25.
//

import Foundation
import SwiftUI
import Combine

final class GlobalState: ObservableObject {
    
    @Published var tokens: [Token] = [.number("0")]
    
    var display: String {
        tokens.map(\.description).joined()
    }
    
    private let operatorSet: Set<CalcKey> = [.add, .subtract, .multiply, .divide]
    
    // MARK: - Key Press Handler
    func keyPressed(_ key: CalcKey) {
        switch key {
        case .zero, .one, .two, .three, .four,
             .five, .six, .seven, .eight, .nine:
            appendDigit(key)
            
        case .add, .subtract, .multiply, .divide:
            replaceOrAppend(.op(key))
            
        case .decimal:
            appendDecimal()
            
        case .percent:
            applyPercent()
            
        case .plusMinus:
            toggleSign()
            
        case .clear:
            tokens = [.number("0")]
            
        case .equals:
            let result = evaluateTokens()
            tokens = [.number(format(result))]
        }
    }
    
    // MARK: - Helpers
    
    private func appendDigit(_ key: CalcKey) {
        let digit = key.rawValue
        if case .number(var text) = tokens.last {
            if text == "0" {
                text = digit
            } else {
                text += digit
            }
            tokens[tokens.count - 1] = .number(text)
        } else {
            tokens.append(.number(digit))
        }
    }
    
    private func replaceOrAppend(_ token: Token) {
        if case .op = tokens.last {
            tokens[tokens.count - 1] = token
        } else {
            tokens.append(token)
        }
    }
    
    private func appendDecimal() {
        if case .number(var text) = tokens.last {
            if !text.contains(".") {
                text += "."
                tokens[tokens.count - 1] = .number(text)
            }
        } else {
            tokens.append(.number("0."))
        }
    }
    
    private func applyPercent() {
        if case .number(let text) = tokens.last,
           let value = Double(text) {
            let percentValue = value / 100
            tokens[tokens.count - 1] = .number(format(percentValue))
        }
    }
    
    private func toggleSign() {
        if case .number(let text) = tokens.last,
           let value = Double(text) {
            let toggled = -value
            tokens[tokens.count - 1] = .number(format(toggled))
        }
    }
    
    private func evaluateTokens() -> Double {
        let expr = tokens.map(\.description)
            .joined()
            .replacingOccurrences(of: "×", with: "*")
            .replacingOccurrences(of: "÷", with: "/")
            .replacingOccurrences(of: "−", with: "-")
            .replacingOccurrences(of: "%", with: "*0.01")
        
        return (NSExpression(format: expr)
                  .expressionValue(with: nil, context: nil) as? NSNumber)?
                  .doubleValue ?? 0
    }
    
    private func format(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.maximumFractionDigits = 8
        formatter.minimumFractionDigits = 0
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: value)) ?? "\(value)"
    }
}

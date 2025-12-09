//
//  Token.swift
//  SwiftUI-Calculator
//
//  Created by Juanzel Staton on 12/4/25.
//

import Foundation

enum Token {
    case number(String)
    case op(CalcKey)
    
    var description: String {
        switch self {
        case .number(let text):
            return text
        case .op(let key):
            return key.rawValue
        }
    }
}

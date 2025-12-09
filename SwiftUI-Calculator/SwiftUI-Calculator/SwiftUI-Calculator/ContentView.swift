//
//  ContentView.swift
//  SwiftUI-Calculator
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var env: GlobalState

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()   // full-screen black background

            VStack {
                Spacer()  // pushes display to top

                // Display
                Text(env.display)
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity,
                           maxHeight: 100,
                           alignment: .bottomTrailing)
                    .padding()

                // Keypad
                VStack(spacing: 10) {

                    // Row 1
                    HStack(spacing: 10) {
                        makeButton(.clear, color: Color(UIColor.darkGray))
                        makeButton(.plusMinus, color: Color(UIColor.darkGray))
                        makeButton(.percent, color: Color(UIColor.darkGray))
                        makeButton(.divide, color: .orange)
                    }

                    // Row 2
                    HStack(spacing: 10) {
                        makeButton(.seven)
                        makeButton(.eight)
                        makeButton(.nine)
                        makeButton(.multiply, color: .orange)
                    }

                    // Row 3
                    HStack(spacing: 10) {
                        makeButton(.four)
                        makeButton(.five)
                        makeButton(.six)
                        makeButton(.subtract, color: .orange)
                    }

                    // Row 4
                    HStack(spacing: 10) {
                        makeButton(.one)
                        makeButton(.two)
                        makeButton(.three)
                        makeButton(.add, color: .orange)
                    }

                    // Row 5
                    HStack(spacing: 10) {
                        makeButton(.zero, width: 168) // spans two columns
                        makeButton(.decimal)
                        makeButton(.equals, color: .orange)
                    }
                }
                .padding(.bottom)
            }
            .padding()
        }
    }

    // MARK: - Button builder
    func makeButton(_ key: CalcKey,
                    color: Color = .gray,
                    width: CGFloat = 80,
                    height: CGFloat = 80) -> some View {
        Button {
            env.keyPressed(key)
        } label: {
            Text(key.rawValue)
                .font(.system(size: 40))
                .frame(width: width, height: height)
                .foregroundColor(.white)
                .background(color)
                .cornerRadius(width / 2)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(GlobalState())
}

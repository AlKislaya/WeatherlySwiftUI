//
//  ColorScemeSwitcher.swift
//  WeatherlySwiftUI
//
//  Created by Alexandra on 21.01.26.
//

import SwiftUI

struct ColorScemeSwitcher: View {
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        Text("Switch to \(colorScheme == .dark ? "Light" : "Dark") Mode")
            .font(.system(size: 18, weight: .medium, design: .default))
            .foregroundStyle(.black)
            .frame(width: 240, height: 60)
            .background(Color.white)
            .clipShape(.buttonBorder)
    }
}
